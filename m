From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfc465cn[lpr,cupswrapper]: init at 1.0.1-1
Date: Sat, 12 Nov 2022 18:09:09 +0000
Message-ID: <200773.c1312541458@nixpkgs.nixlore.dev>
In-Reply-To: <200773@nixpkgs.nixlore.dev>
References: <200773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200773#issuecomment-1312541458
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, welcome to nixpkgs!

We need references to those two packages in `pkgs/top-level/all-packages.nix`, then others can `nix-build -A <attribute>` to build them.

We also require individual commits per attribute you are touching, so that would be one for adding yourself as a maintainer, then one for each package.

Thanks!
