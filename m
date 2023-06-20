From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp-analysis: etc
Date: Tue, 20 Jun 2023 10:01:18 +0000
Message-ID: <237928.rc1235036557@nixpkgs.nixlore.dev>
In-Reply-To: <237928.patch.8c2fccc52542@nixpkgs.nixlore.dev>
References: <237928@nixpkgs.nixlore.dev> <237928.patch.8c2fccc52542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237928#discussion_r1235036557
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
> @@ -39,7 +38,7 @@ let
>    packages = [ "classical" "analysis" ];
>  
>    mathcomp_ = package: let
> -      classical-deps = [ mathcomp.algebra mathcomp-finmap hierarchy-builder ];
> +      classical-deps = [ mathcomp.algebra mathcomp-finmap ];

@CohenCyril I'm not sure I get that change, it seems to me that old (pre MathComp 2) versions of analysis still depend on hierarchy-builder?
