From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.mtime:_1.2.0_=E2=86=92_1.4.0?=
Date: Mon, 21 Nov 2022 23:24:04 +0000
Message-ID: <201769.rc1028604664@nixpkgs.nixlore.dev>
In-Reply-To: <201769.patch.fc9befaedcc4@nixpkgs.nixlore.dev>
References: <201769@nixpkgs.nixlore.dev> <201769.patch.fc9befaedcc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201769#discussion_r1028604664
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mtime/default.nix b/pkgs/development/ocaml-modules/mtime/default.nix
> @@ -1,37 +1,25 @@
> [...]
> -  inherit (param) version;
> +  version = "1.4.0";
>  
>    src = fetchurl {
> -    url = "https://erratique.ch/software/mtime/releases/mtime-${param.version}.tbz";
> -    inherit (param) sha256;
> +    url = "https://erratique.ch/software/mtime/releases/mtime-${version}.tbz";
> +    sha256 = "sha256-VQyYEk8+57Yq8SUuYossaQUHZKqemHDJtf4LK8qjxvc=";

Note the preferred attribute is apparently now `hash` rather than `sha256`.
