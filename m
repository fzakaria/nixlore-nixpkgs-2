From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnatboot: 4.1 -> 11.2.0-4
Date: Tue, 12 Jul 2022 19:55:28 +0000
Message-ID: <177579.rc919367201@nixpkgs.nixlore.dev>
In-Reply-To: <177579.patch.4b29b4965423@nixpkgs.nixlore.dev>
References: <177579@nixpkgs.nixlore.dev> <177579.patch.4b29b4965423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177579#discussion_r919367201
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gnatboot/default.nix b/pkgs/development/compilers/gnatboot/default.nix
> @@ -1,41 +1,37 @@
> [...]
> -      url = "mirror://gentoo/distfiles/gnatboot-4.1-amd64.tar.bz2";
> -      sha256 = "1li4d52lmbnfs6llcshlbqyik2q2q4bvpir0f7n38nagp0h6j0d4";
> -    }
> -  else
> -    throw "Platform not supported";
> +  src = fetchzip {
> +    url = "https://github.com/alire-project/GNAT-FSF-builds/releases/download/gnat-${version}/gnat-x86_64-linux-${version}.tar.gz";
> +    hash = "sha256-8fMBJp6igH+Md5jE4LMubDmC4GLt4A+bZG/Xcz2LAJQ=";

error: hash mismatch in fixed-output derivation '/nix/store/ahhz9rbjlcdzwq4dbi3lk4azkwfpwgc2-source.drv':
         specified: sha256-8fMBJp6igH+Md5jE4LMubDmC4GLt4A+bZG/Xcz2LAJQ=
            got:    sha256-DS4KzY+K6YYfdHp1YrjLEev83AM9s2POfDaKHwInv48=
