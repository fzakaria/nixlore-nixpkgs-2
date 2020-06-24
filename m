From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix does not fetch packages from the binary cache
Date: Wed, 24 Jun 2020 20:58:40 +0000
Message-ID: <91338.c649067986@nixpkgs.nixlore.dev>
In-Reply-To: <91338@nixpkgs.nixlore.dev>
References: <91338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91338#issuecomment-649067986
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems that after the reboot Linux updated from `5.6.18, NixOS, 20.03.2262.2b417708c28 (Markhor)` to `5.7.2, NixOS, 20.09pre229574.0a146054bdf (Nightingale)`

It seems you switched channels. Your initial post also shows that you are running 20.03 and root was following 20.09pre. Additionally the auto-upgrade in your config follows unstable. This might lead to a mix of channels and therefore to the local re-builds.
