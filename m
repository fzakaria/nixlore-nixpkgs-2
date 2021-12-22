From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.pfff: init at 2021-12-14
Date: Wed, 22 Dec 2021 17:41:46 +0000
Message-ID: <151722.rc774062367@nixpkgs.nixlore.dev>
In-Reply-To: <151722.patch.fe1617402f5b@nixpkgs.nixlore.dev>
References: <151722@nixpkgs.nixlore.dev> <151722.patch.fe1617402f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151722#discussion_r774062367
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/easy_logging/default.nix b/pkgs/development/ocaml-modules/easy_logging/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  strictDeps = true;
> +
> +  meta = with lib; {
> +    description = "Module to log messages";
> +    homepage = "https://sapristi.github.io/easy_logging/";
> +    license = licenses.mpl20;
> +    maintainers = [ ];
> +    platforms = ocaml.meta.platforms or [];

Already set by `buildDunePackage`.
