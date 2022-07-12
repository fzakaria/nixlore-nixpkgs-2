From: "ethindp" <ethindp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnatboot: 4.1 -> 11.2.0-4
Date: Tue, 12 Jul 2022 20:29:57 +0000
Message-ID: <177579.rc919399634@nixpkgs.nixlore.dev>
In-Reply-To: <177579.rc919367201@nixpkgs.nixlore.dev>
References: <177579@nixpkgs.nixlore.dev> <177579.rc919367201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177579#discussion_r919399634
X-GitHub-Login: ethindp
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

This is quite odd; it doesn't happen on my machine at all.
