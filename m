From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvimpager: 0.10 -> 0.10.4
Date: Sun, 14 Nov 2021 22:37:24 +0000
Message-ID: <146031.rc748920841@nixpkgs.nixlore.dev>
In-Reply-To: <146031.patch.145cae01895e@nixpkgs.nixlore.dev>
References: <146031@nixpkgs.nixlore.dev> <146031.patch.145cae01895e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146031#discussion_r748920841
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
> @@ -26,9 +26,6 @@ stdenv.mkDerivation rec {
>    preBuild = ''
>      patchShebangs nvimpager
>      substituteInPlace nvimpager --replace ':-nvim' ':-${neovim}/bin/nvim'
> -    # remove git command from makefile as we run from a tarball
> -    # replace with actual timestamp of the commit
> -    substituteInPlace makefile --replace '$(shell git log -1 --no-show-signature --pretty="%ct")' 1623019602

https://github.com/lucc/nvimpager/commit/8882560b3831c4d7b36c8137176f8858db15eb52
