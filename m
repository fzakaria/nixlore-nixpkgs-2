From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Fri, 29 Jul 2022 14:24:18 +0000
Message-ID: <170215.rc933326777@nixpkgs.nixlore.dev>
In-Reply-To: <170215.patch.cee9981b32cd@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev> <170215.patch.cee9981b32cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#discussion_r933326777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpfr/default.nix b/pkgs/development/libraries/mpfr/default.nix
> @@ -25,7 +34,12 @@ stdenv.mkDerivation rec {
>  
>    configureFlags =
>      lib.optional stdenv.hostPlatform.isSunOS "--disable-thread-safe" ++

```suggestion
  configureFlags = lib.optional stdenv.hostPlatform.isSunOS "--disable-thread-safe"
```
