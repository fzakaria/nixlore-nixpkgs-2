From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.bls12-381
Date: Wed, 14 Jul 2021 12:46:59 +0000
Message-ID: <129509.rc669582191@nixpkgs.nixlore.dev>
In-Reply-To: <129509.patch.a1cc453f8c09@nixpkgs.nixlore.dev>
References: <129509@nixpkgs.nixlore.dev> <129509.patch.a1cc453f8c09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129509#discussion_r669582191
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bls12-381/default.nix b/pkgs/development/ocaml-modules/bls12-381/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "dannywillems";
> +    repo = "ocaml-bls12-381";
> +    rev = version;
> +    sha256 = "1s8n657fsl2gs01p7v2ffpcfzymavifhhpriyx1gq5qh4zvvw4vr";
> +  };
> +  useDune2 = true;
> +

```suggestion

  minimalOCamlVersion = "4.08";

```
