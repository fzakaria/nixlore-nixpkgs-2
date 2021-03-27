From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: 2.8.5 -> 3.0.1
Date: Sat, 27 Mar 2021 01:49:36 +0000
Message-ID: <117743.rc602652540@nixpkgs.nixlore.dev>
In-Reply-To: <117743.patch.9ee5c8c70a96@nixpkgs.nixlore.dev>
References: <117743@nixpkgs.nixlore.dev> <117743.patch.9ee5c8c70a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117743#discussion_r602652540
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
> @@ -1,5 +1,5 @@
>  {
> -  lib, stdenv, buildPackages, fetchurl, fetchpatch,
> +  lib, stdenv, buildPackages, fetchurl,
>    runCommand,
>    autoconf, automake, libtool,
>    enablePython ? false, python ? null,

```suggestion
  enablePython ? false, python,
```
