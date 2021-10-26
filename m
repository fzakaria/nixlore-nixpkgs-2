From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.mrmime: init 0.5.0
Date: Tue, 26 Oct 2021 19:29:53 +0000
Message-ID: <142950.rc736855042@nixpkgs.nixlore.dev>
In-Reply-To: <142950.patch.5c1805966ff9@nixpkgs.nixlore.dev>
References: <142950@nixpkgs.nixlore.dev> <142950.patch.5c1805966ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142950#discussion_r736855042
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/coin/default.nix b/pkgs/development/ocaml-modules/coin/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, ocaml
> +, re
> +}:
> +
> +buildDunePackage rec {
> +  pname = "coin";
> +  version = "0.1.3";
> +

```suggestion

  minimalOCamlVersion = "4.03";

```
