From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycc: fix build on darwin
Date: Fri, 27 Nov 2020 12:27:40 +0000
Message-ID: <100748.rc531573828@nixpkgs.nixlore.dev>
In-Reply-To: <100748.patch.cfa8ff2b596f@nixpkgs.nixlore.dev>
References: <100748@nixpkgs.nixlore.dev> <100748.patch.cfa8ff2b596f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100748#discussion_r531573828
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinycc/default.nix b/pkgs/development/compilers/tinycc/default.nix
> @@ -1,4 +1,11 @@
> -{ stdenv, lib, fetchFromRepoOrCz, perl, texinfo }:
> +{ stdenv, lib

```suggestion
{ stdenv
```
