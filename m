From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.faraday:_0.8.1_=E2=86=92_0.8.2?=
Date: Fri, 21 Oct 2022 09:23:15 +0000
Message-ID: <196958.rc1001571714@nixpkgs.nixlore.dev>
In-Reply-To: <196958.rc1001214528@nixpkgs.nixlore.dev>
References: <196958@nixpkgs.nixlore.dev> <196958.rc1001214528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196958#discussion_r1001571714
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/faraday/default.nix b/pkgs/development/ocaml-modules/faraday/default.nix
> @@ -2,22 +2,18 @@
>  
>  buildDunePackage rec {
>    pname = "faraday";
> -  version = "0.8.1";
> -
> -  useDune2 = true;
> -
> -  minimumOCamlVersion = "4.02";

That’s right. But you don’t explain why you think one of those is better than the other.
