From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.pfff: init at 2021-12-14
Date: Wed, 22 Dec 2021 17:39:57 +0000
Message-ID: <151722.rc774061229@nixpkgs.nixlore.dev>
In-Reply-To: <151722.patch.a2e8bd1d56bc@nixpkgs.nixlore.dev>
References: <151722@nixpkgs.nixlore.dev> <151722.patch.a2e8bd1d56bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151722#discussion_r774061229
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pfff/default.nix b/pkgs/development/ocaml-modules/pfff/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tools and APIs for program analysis, code visualization, refactoring";
> +    homepage = "https://github.com/returntocorp/pfff/wiki";
> +    license = licenses.lgpl21Only;
> +    maintainers = [ ];
> +    platforms = ocaml.meta.platforms or [];

Already set by `buildDunePackage`.
