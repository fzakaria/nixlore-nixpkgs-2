From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.awa:_0.1.0_=E2=86=92_0.1.1?=
Date: Mon, 23 Jan 2023 02:12:42 +0000
Message-ID: <212050.rc1083601575@nixpkgs.nixlore.dev>
In-Reply-To: <212050.patch.353d8b7e0228@nixpkgs.nixlore.dev>
References: <212050@nixpkgs.nixlore.dev> <212050.patch.353d8b7e0228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212050#discussion_r1083601575
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/hkdf/default.nix b/pkgs/development/ocaml-modules/hkdf/default.nix
> @@ -4,15 +4,14 @@ buildDunePackage rec {
>    pname = "hkdf";
>    version = "1.0.4";
>  
> -  minimumOCamlVersion = "4.07";
> +  minimalOCamlVersion = "4.08";

Why this change ? source haven't changed. If it is related to `duneVersion = "3";` can you move this check to `buildDunePackage` so we don't forget to update other package ?
