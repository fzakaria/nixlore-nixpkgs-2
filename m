From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wine-wayland: added derivation for building the experimental Wayland driver for Wine
Date: Mon, 24 Jan 2022 02:46:27 +0000
Message-ID: <153932.c1019662833@nixpkgs.nixlore.dev>
In-Reply-To: <153932@nixpkgs.nixlore.dev>
References: <153932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153932#issuecomment-1019662833
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Those build failures are rather strange; could you share the reason for them?
> 
> If I had to guess my machine OOM'd :P

Something similar happens to me with `nixpkgs-review`, where I run out of "disk space" (due to having a tmpfs root, most likely, which means it's actually OOMing). However, building the packages individually works and I can confirmed I have overridden Lutris to use `wineWowPackages.waylandFull` and it works as intended.

As for Lutris being listed as broken, all I could find was this: https://github.com/NixOS/nixpkgs/pull/155529#issuecomment-1019567947

which suggests it's an unrelated issue to Wine.
