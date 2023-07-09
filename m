From: "andy5995" <andy5995@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: boswars
Date: Sun, 09 Jul 2023 06:06:57 +0000
Message-ID: <241255.c1627616552@nixpkgs.nixlore.dev>
In-Reply-To: <241255@nixpkgs.nixlore.dev>
References: <241255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241255#issuecomment-1627616552
X-GitHub-Login: andy5995
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The game builds without issues in a shell with:
> 
> `nix-shell -p python311Full zlib libGLU SDL2 pkg-config lua5_1 libpng`
> 
> and then calling `./make.py` which generates the binary `./fbuild/release/boswars`
> 
> It should be possible to make a package that calls the python script in the `buildPhase` and creates the outputs. The AUR package can serve as a reference: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=boswars

It's also already packaged for many other distros. https://repology.org/project/boswars/versions

@febdoctor expects to release within the next few weeks, now that he's migrated the code to use sdl2.

@Rampoina @TomaSajt  thanks for working on this.
