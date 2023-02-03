From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-cim: init at 5.1
Date: Fri, 03 Feb 2023 06:10:51 +0000
Message-ID: <211814.rc1095389688@nixpkgs.nixlore.dev>
In-Reply-To: <211814.patch.9b3774cc90f4@nixpkgs.nixlore.dev>
References: <211814@nixpkgs.nixlore.dev> <211814.patch.9b3774cc90f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211814#discussion_r1095389688
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gnu-cim/default.nix b/pkgs/development/compilers/gnu-cim/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      It offers a class concept, separate compilation with full type checking,
> +      interface to external C routines, an application package for process
> +      simulation and a coroutine concept. Commonly used with the Demos for
> +      discrete event modelling.
> +    '';
> +    homepage = "https://www.gnu.org/software/cim/";
> +    license = licenses.gpl2;
> +    platforms = platforms.all;

build is failing on darwin.
