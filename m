From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_2-dev: init at dev.go2go branch
Date: Thu, 24 Dec 2020 21:56:27 +0000
Message-ID: <107538.rc548753958@nixpkgs.nixlore.dev>
In-Reply-To: <107538.patch.fd6f76bf9bb2@nixpkgs.nixlore.dev>
References: <107538@nixpkgs.nixlore.dev> <107538.patch.fd6f76bf9bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107538#discussion_r548753958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/2-dev.nix b/pkgs/development/compilers/go/2-dev.nix
> @@ -0,0 +1,262 @@
> +{ pkgs, stdenv, fetchurl, fetchgit, tzdata, iana-etc, runCommand
> +, perl, which, pkgconfig, patch, procps, pcre, cacert, Security, Foundation

```suggestion
, perl, which, pkg-config, patch, procps, pcre, cacert, Security, Foundation
```
