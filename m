From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.datadog_trace: 0.82.0 -> 0.89.0
Date: Sun, 09 Jul 2023 23:57:51 +0000
Message-ID: <242166.rc1257571588@nixpkgs.nixlore.dev>
In-Reply-To: <242166@nixpkgs.nixlore.dev>
References: <242166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242166#discussion_r1257571588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-pecl.nix b/pkgs/build-support/build-pecl.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, lib, php, autoreconfHook, fetchurl, re2c, nix-update-script }:
> +{ stdenv, lib, php, autoreconfHook, fetchurl, re2c, nix-update-script }@imports:

```suggestion
{ stdenv, lib, php, autoreconfHook, fetchurl, re2c, nix-update-script }@args:
```
that is the standard variable we use for this. Also unless we are using ... @args does not much.
