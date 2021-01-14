From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp-abel: init at 1.0.0
Date: Thu, 14 Jan 2021 07:11:17 +0000
Message-ID: <109330.rc557087111@nixpkgs.nixlore.dev>
In-Reply-To: <109330.patch.f06be1bcf958@nixpkgs.nixlore.dev>
References: <109330@nixpkgs.nixlore.dev> <109330.patch.f06be1bcf958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109330#discussion_r557087111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp-abel/default.nix b/pkgs/development/coq-modules/mathcomp-abel/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +      { cases = [ (range "8.10" "8.13") (range "1.11.0" "1.12.0") ]; out = "1.0.0"; }
> +    ] null;
> +
> +  propagatedBuildInputs = [ mathcomp.field mathcomp-real-closed ];
> +
> +  meta = {
> +    description = "Abel - Galois and Abel - Ruffini Theorems";
> +    license = licenses.cecill-c;

Please add a maintainer.
