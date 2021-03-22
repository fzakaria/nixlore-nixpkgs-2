From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-freestanding: init at 0.6.4
Date: Mon, 22 Mar 2021 00:23:56 +0000
Message-ID: <116693.rc598363851@nixpkgs.nixlore.dev>
In-Reply-To: <116693.patch.37546f86f4c3@nixpkgs.nixlore.dev>
References: <116693@nixpkgs.nixlore.dev> <116693.patch.37546f86f4c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116693#discussion_r598363851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-freestanding/default.nix b/pkgs/development/ocaml-modules/ocaml-freestanding/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +      (cartesianProductOfSets {
> +          arch = [ "aarch64" "x86_64" ];
> +          os = [ "linux" ];
> +      } ++ [
> +        { arch = "x86_64"; os = "freebsd"; }
> +        { arch = "x86_64"; os = "openbsd"; }
> +      ]);
> +  };

Can we simplify this to x86_64?
