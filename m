From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oathToolkit: 2.6.2 -> 2.6.6
Date: Tue, 27 Apr 2021 13:11:29 +0000
Message-ID: <120610.rc621193512@nixpkgs.nixlore.dev>
In-Reply-To: <120610.patch.932adda8a771@nixpkgs.nixlore.dev>
References: <120610@nixpkgs.nixlore.dev> <120610.patch.932adda8a771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120610#discussion_r621193512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/oath-toolkit/default.nix b/pkgs/tools/security/oath-toolkit/default.nix
> @@ -1,48 +1,25 @@
> -{ lib, stdenv, fetchFromGitLab, fetchpatch, pam, xmlsec, autoreconfHook, pkg-config, libxml2, gtk-doc, perl, gengetopt, bison, help2man }:
> +{ lib, stdenv, fetchurl, pam, xmlsec }:
>  
>  let
>    securityDependency =
>      if stdenv.isDarwin then xmlsec
>      else pam;

```suggestion
```
