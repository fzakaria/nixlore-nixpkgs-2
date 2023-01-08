From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_acpica-tools:_20220331_=E2=86=92_20221020?=
Date: Sun, 08 Jan 2023 23:05:42 +0000
Message-ID: <209739.rc1064217166@nixpkgs.nixlore.dev>
In-Reply-To: <209739.patch.d129e434bae2@nixpkgs.nixlore.dev>
References: <209739@nixpkgs.nixlore.dev> <209739.patch.d129e434bae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209739#discussion_r1064217166
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/acpica-tools/default.nix b/pkgs/tools/system/acpica-tools/default.nix
> @@ -27,7 +29,10 @@ stdenv.mkDerivation rec {
>      "iasl"
>    ];
>  
> -  NIX_CFLAGS_COMPILE = "-O3";
> +  NIX_CFLAGS_COMPILE = [
> +    "-Wno-dangling-pointer"

1. why?
2. failing on Darwin.
