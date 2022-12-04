From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Sun, 04 Dec 2022 07:12:45 +0000
Message-ID: <201081.c1336338391@nixpkgs.nixlore.dev>
In-Reply-To: <201081@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#issuecomment-1336338391
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more cleanup pass, hopefully the last one: limited `meta.platforms` to `x86_64-linux` since this is not useful outside of those targets anyway + a few formatting nits. Will probably merge this once ofborg is done, we can fix up the nits later if necessary.
