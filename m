From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_acpica-tools:_20220331_=E2=86=92_20221020?=
Date: Mon, 09 Jan 2023 03:29:47 +0000
Message-ID: <209739.rc1064263763@nixpkgs.nixlore.dev>
In-Reply-To: <209739.patch.d129e434bae2@nixpkgs.nixlore.dev>
References: <209739@nixpkgs.nixlore.dev> <209739.patch.d129e434bae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209739#discussion_r1064263763
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/acpica-tools/default.nix b/pkgs/tools/system/acpica-tools/default.nix
> @@ -7,11 +7,13 @@
> [...]
>  
>    src = fetchurl {
> -    url = "https://acpica.org/sites/acpica/files/acpica-unix-${version}.tar.gz";
> -    hash = "sha256-rK/2ixTx4IBOu/xLlyaKTMvvz6BTsC7Zkk8rFNipjiE=";
> +    # 20221020 has a weird filename published: https://acpica.org/node/201
> +    url = "https://acpica.org/sites/acpica/files/acpica-unix-${version}.tar_0.gz";
> +    hash = "sha256-M6LjlKygylfUAYr+PaNA361etFsbkwDoHdWV/aB88cU=";
> +    name = "acpica-unix-${version}.tar.gz";

Usually `name` attribute comes first when it is used on (sub)expressions.
