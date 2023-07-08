From: "Rampoina" <Rampoina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: boswars
Date: Sat, 08 Jul 2023 20:19:31 +0000
Message-ID: <241255.c1627481911@nixpkgs.nixlore.dev>
In-Reply-To: <241255@nixpkgs.nixlore.dev>
References: <241255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241255#issuecomment-1627481911
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The game builds without issues in a shell with:

`nix-shell -p python311Full zlib libGLU SDL2 pkg-config lua5_1 libpng`

and then calling `./make.py` which generates the binary `./fbuild/release/boswars`

It should be possible to make a package that calls the python script in the `buildPhase` and creates the outputs.
The AUR package can serve as a reference: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=boswars
