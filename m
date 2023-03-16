From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.data-encoding:_0.5.3_=E2=86=92_0.?= =?utf-8?q?6?=
Date: Thu, 16 Mar 2023 17:44:40 +0000
Message-ID: <221443.rc1139140601@nixpkgs.nixlore.dev>
In-Reply-To: <221443.patch.9a82495045f6@nixpkgs.nixlore.dev>
References: <221443@nixpkgs.nixlore.dev> <221443.patch.9a82495045f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221443#discussion_r1139140601
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/data-encoding/default.nix b/pkgs/development/ocaml-modules/data-encoding/default.nix
> @@ -14,15 +14,18 @@
>  , ppx_expect
>  }:
>  
> -buildDunePackage {
> +buildDunePackage rec {
>    pname = "data-encoding";
> -  version = "0.5.3";
> +  version = "0.6";

```suggestion
  version = "1.0.0";
```

Upstream has released:
* v1.0.0: https://gitlab.com/nomadic-labs/data-encoding/-/tags/v1.0.0
* v0.7.1: https://gitlab.com/nomadic-labs/data-encoding/-/tags/v0.7.1

Is it still desirable to upgrade to `0.6` and not newer version?
