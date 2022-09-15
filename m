From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.mirage-unix:_4.0.1_=E2=86=92_5.0.?= =?utf-8?q?1;_mirage-crypto:_0.10.5_=E2=86=92_0.10.7?=
Date: Thu, 15 Sep 2022 13:24:19 +0000
Message-ID: <191157.rc971983087@nixpkgs.nixlore.dev>
In-Reply-To: <191157.patch.384f3c53a83a@nixpkgs.nixlore.dev>
References: <191157@nixpkgs.nixlore.dev> <191157.patch.384f3c53a83a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191157#discussion_r971983087
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-crypto/default.nix b/pkgs/development/ocaml-modules/mirage-crypto/default.nix
> @@ -1,23 +1,21 @@
> [...]
>  
>  buildDunePackage rec {
> -  minimumOCamlVersion = "4.08";
> +  minimalOCamlVersion = "4.08";
>  
>    pname = "mirage-crypto";
> -  version = "0.10.5";
> +  version = "0.10.6";

```suggestion
  version = "0.10.7";
```
`0.10.7` is available. Is `0.10.6` still desirable?
