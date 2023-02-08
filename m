From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.riscof: init 1.25.2
Date: Wed, 08 Feb 2023 13:44:03 +0000
Message-ID: <213832.rc1100160397@nixpkgs.nixlore.dev>
In-Reply-To: <213832.rc1099843178@nixpkgs.nixlore.dev>
References: <213832@nixpkgs.nixlore.dev> <213832.rc1099843178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213832#discussion_r1100160397
X-GitHub-Login: vbgl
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

Here is an example: https://github.com/NixOS/nixpkgs/blob/9313ae3ba50422fb5b916103dcca9d77898264fa/pkgs/development/ocaml-modules/uuidm/default.nix#L3-L4

`minimalOCamlVersion` is handled by `buildDunePackage` only.
