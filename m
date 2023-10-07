From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Sat, 07 Oct 2023 14:45:13 +0000
Message-ID: <181866.rc1349530105@nixpkgs.nixlore.dev>
In-Reply-To: <181866.rc1346652735@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.rc1346652735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r1349530105
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xu4/default.nix b/pkgs/games/xu4/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +    # disable git submodule init as part of build
> +    sed --in-place 's/^\s*git submodule.*//g' src/Makefile.common
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  buildInputs = [

Removed in https://github.com/NixOS/nixpkgs/pull/181866/commits/571e02812f5da12fd851557ebbacea72fc7b5121
