From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Wed, 21 Jul 2021 10:22:23 +0000
Message-ID: <126990.rc673850468@nixpkgs.nixlore.dev>
In-Reply-To: <126990.r711493614@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev> <126990.r711493614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r673850468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ippcrypto/default.nix b/pkgs/os-specific/linux/ippcrypto/default.nix
> @@ -0,0 +1,102 @@
> +{ lib,
> +  stdenvNoCC,
> +  fetchpatch,
> +  fetchurl,
> +  fetchFromGitHub,
> +  autoconf,
> +  automake,

```suggestion
{ lib
, stdenvNoCC
, fetchpatch
, fetchurl
, fetchFromGitHub
, autoconf
, automake
```
and so on
