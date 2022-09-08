From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] classicube: init at 1.3.2
Date: Thu, 08 Sep 2022 20:39:44 +0000
Message-ID: <189491.rc966400349@nixpkgs.nixlore.dev>
In-Reply-To: <189491.patch.df0f1f531a40@nixpkgs.nixlore.dev>
References: <189491@nixpkgs.nixlore.dev> <189491.patch.df0f1f531a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189491#discussion_r966400349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/classicube/default.nix b/pkgs/games/classicube/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  buildInputs = [ SDL2 libGL curl openal liberation_ttf ];
> +
> +  buildPhase = ''
> +    cd 'src'
> +    make
> +    cd -
> +  '';

Please change the directory in preBuild.
