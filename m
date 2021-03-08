From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.mathcomp: etc
Date: Mon, 08 Mar 2021 18:04:43 +0000
Message-ID: <115417.rc589635406@nixpkgs.nixlore.dev>
In-Reply-To: <115417.patch.8e255a6388da@nixpkgs.nixlore.dev>
References: <115417@nixpkgs.nixlore.dev> <115417.patch.8e255a6388da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115417#discussion_r589635406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
> @@ -55,27 +55,47 @@ let
> [...]
> +        extraBuildInputs = [ ncurses which ];
>          propagatedBuildInputs = mathcomp-deps;
>  
>          buildFlags = optional withDoc "doc";
>  
>          preBuild = ''
>            patchShebangs etc/utils/ssrcoqdep || true
> +          patchShebangs etc/buildlibgraph || true

Why should that fail?
