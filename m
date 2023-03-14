From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freenet: build01494 -> 01497
Date: Tue, 14 Mar 2023 00:30:19 +0000
Message-ID: <207883.rc1134747446@nixpkgs.nixlore.dev>
In-Reply-To: <207883.patch.68cb767b94f7@nixpkgs.nixlore.dev>
References: <207883@nixpkgs.nixlore.dev> <207883.patch.68cb767b94f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207883#discussion_r1134747446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/freenet/default.nix b/pkgs/applications/networking/p2p/freenet/default.nix
> @@ -1,61 +1,108 @@
> -{ lib, stdenv, fetchurl, jdk, bash, coreutils, substituteAll, nixosTests, jna }:
> +{ lib, stdenv, fetchurl, fetchFromGitHub, jdk, gradle_4, bash, coreutils
> +, substituteAll, nixosTests, perl }:
>  
>  let
> -  version = "build01494";
> +  version = "build01495";

```suggestion
  version = "01495";
```
we strip prefixes like that
