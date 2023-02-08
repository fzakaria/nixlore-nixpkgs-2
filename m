From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.riscof: init 1.25.2
Date: Wed, 08 Feb 2023 13:41:23 +0000
Message-ID: <213832.rc1100157451@nixpkgs.nixlore.dev>
In-Reply-To: <213832.rc1099843178@nixpkgs.nixlore.dev>
References: <213832@nixpkgs.nixlore.dev> <213832.rc1099843178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213832#discussion_r1100157451
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lem/default.nix b/pkgs/development/ocaml-modules/lem/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    owner = "rems-project";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-ZQgcuIVRkJS0KtpzjbO4OPHGg6B0TadWA6XpRir30y8=";
> +  };
> +
> +  minimalOCamlVersion = "4.07";
> +

What do you mean? I check a couple of other ocaml packages, couldn't find any that use `throw`, but all of them used `minimalOCamlVersion`/`minimumOCamlVersion`
