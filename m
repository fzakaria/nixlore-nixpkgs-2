From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.dtools, ocamlPackages.duppy, ocamlPackages.lo, ocamlPackages.magic: init
Date: Sat, 04 Jun 2022 21:36:28 +0000
Message-ID: <176149.rc889618099@nixpkgs.nixlore.dev>
In-Reply-To: <176149.patch.8c632e4223f8@nixpkgs.nixlore.dev>
References: <176149@nixpkgs.nixlore.dev> <176149.patch.8c632e4223f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176149#discussion_r889618099
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/magic/default.nix b/pkgs/development/ocaml-modules/magic/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "magic";
> +  version = "0.7.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "Chris00";
> +    repo = "ocaml-magic";
> +    rev = "510c473d222a3d3d900b8ae1892d13e0d49d08be";

```suggestion
    rev = "510c473d222a3d3d900b8ae1892d13e0d49d08be"; # no tags in repo
```
