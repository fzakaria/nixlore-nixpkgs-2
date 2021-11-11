From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix replaceStdenv evaluation: avoid infinite recursion
Date: Thu, 11 Nov 2021 13:25:43 +0000
Message-ID: <144747.rc747496819@nixpkgs.nixlore.dev>
In-Reply-To: <144747@nixpkgs.nixlore.dev>
References: <144747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144747#discussion_r747496819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -1,5 +1,6 @@
>  { stdenv, lib, buildPackages
> -, autoreconfHook, bison, texinfo, fetchurl, perl, xz, libiconv, gmp ? null
> +, autoreconfHook
> +, bison, texinfo, fetchurl, perl, xz, libiconv, gmp ? null

```suggestion
, autoreconfHook, bison, texinfo, fetchurl, perl, xz, libiconv, gmp ? null
```
