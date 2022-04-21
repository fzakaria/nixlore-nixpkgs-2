From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tpm2-pytss: fix build 1.1.0
Date: Thu, 21 Apr 2022 23:41:28 +0000
Message-ID: <169611.rc855666915@nixpkgs.nixlore.dev>
In-Reply-To: <169611.patch.b6aeb25bec1d@nixpkgs.nixlore.dev>
References: <169611@nixpkgs.nixlore.dev> <169611.patch.b6aeb25bec1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169611#discussion_r855666915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tpm2-pytss/default.nix b/pkgs/development/python-modules/tpm2-pytss/default.nix
> @@ -1,28 +1,23 @@
> [...]
> -, pkg-config, swig
> +, pkgconfig, asn1crypto, swig
>  , tpm2-tss
>  , cryptography, ibm-sw-tpm2
>  }:
>  
>  buildPythonPackage rec {
>    pname = "tpm2-pytss";

```suggestion
```
