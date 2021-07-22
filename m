From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-pkcs11: 1.5.0 -> 1.6.0
Date: Thu, 22 Jul 2021 14:30:50 +0000
Message-ID: <130568.rc674855051@nixpkgs.nixlore.dev>
In-Reply-To: <130568.patch.cc2ed4b0e04a@nixpkgs.nixlore.dev>
References: <130568@nixpkgs.nixlore.dev> <130568.patch.cc2ed4b0e04a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130568#discussion_r674855051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tpm2-pkcs11/default.nix b/pkgs/misc/tpm2-pkcs11/default.nix
> @@ -1,18 +1,18 @@
> -{ stdenv, lib, fetchFromGitHub, substituteAll
> +{ stdenv, lib, fetchFromGitHub, substituteAll, nix-update-script
>  , pkg-config, autoreconfHook, autoconf-archive, makeWrapper, patchelf
>  , tpm2-tss, tpm2-tools, opensc, openssl, sqlite, python37, glibc, libyaml
>  , abrmdSupport ? true, tpm2-abrmd ? null

```suggestion
, abrmdSupport ? true, tpm2-abrmd
```
