From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libertinus: 6.9 -> 7.040
Date: Mon, 16 Aug 2021 13:36:57 +0000
Message-ID: <132297.rc689544442@nixpkgs.nixlore.dev>
In-Reply-To: <132297.patch.d87b85e8ac6d@nixpkgs.nixlore.dev>
References: <132297@nixpkgs.nixlore.dev> <132297.patch.d87b85e8ac6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132297#discussion_r689544442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/libertinus/default.nix b/pkgs/data/fonts/libertinus/default.nix
> @@ -1,29 +1,29 @@
> [...]
>  let
> -  version = "6.9";
> -in fetchFromGitHub rec {
> +  version = "7.040";
> +in fetchurl rec {
>    name = "libertinus-${version}";
> +  url = "https://github.com/alerque/libertinus/releases/download/v${version}/Libertinus-${version}.tar.xz";
> +  sha256 = "sha256-GT2kBfTCP1lf8SYG0z6iii/1482hx3uUNsPTCrM+DKQ=";

```suggestion
  sha256 = "0z658r88p52dyrcslv0wlccw0sw7m5jz8nbqizv95nf7bfw96iyk";
```
