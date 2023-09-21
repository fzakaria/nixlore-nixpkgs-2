From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_soupault:_4.6.0_=E2=86=92_4.7.0?=
Date: Thu, 21 Sep 2023 06:39:51 +0000
Message-ID: <256151.rc1332547219@nixpkgs.nixlore.dev>
In-Reply-To: <256151.rc1332522836@nixpkgs.nixlore.dev>
References: <256151@nixpkgs.nixlore.dev> <256151.rc1332522836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256151#discussion_r1332547219
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
> @@ -9,35 +9,36 @@
> [...]
>  in
>  ocamlPackages.buildDunePackage {
>    inherit pname version;
>  
>    minimalOCamlVersion = "4.13";
>  
> -  duneVersion = "3";
> +  flambdaSupport = true;

Removing the `duneVersion` attribute is fine.

My remark was about the `flambdaSupport` attribute which is neither used by `buildDunePackage` nor by `mkDerivation`.
