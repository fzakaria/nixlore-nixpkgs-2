From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak service is broken in recent nixpkgs
Date: Wed, 25 Aug 2021 21:21:05 +0000
Message-ID: <135313.c905884324@nixpkgs.nixlore.dev>
In-Reply-To: <135313@nixpkgs.nixlore.dev>
References: <135313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135313#issuecomment-905884324
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dhess
> If you want to use nixos-unstable somewhat stabley as far as I understand it you should set `stateVersion` to the latest released version (`21.05` currently). 

Success! This worked great. I'm now running Keycloak 15 after setting `system.stateVersion = "21.05"` on this host.
