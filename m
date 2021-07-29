From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 1.8.9 -> 1.8.11
Date: Thu, 29 Jul 2021 11:27:53 +0000
Message-ID: <131857.rc679065292@nixpkgs.nixlore.dev>
In-Reply-To: <131857.patch.99dad34bf7ea@nixpkgs.nixlore.dev>
References: <131857@nixpkgs.nixlore.dev> <131857.patch.99dad34bf7ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131857#discussion_r679065292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fluent-bit/default.nix b/pkgs/tools/misc/fluent-bit/default.nix
> @@ -1,26 +1,33 @@
> -{ lib, stdenv, fetchFromGitHub, cmake, flex, bison, systemd }:
> +{ lib, stdenv, fetchFromGitHub, cmake, flex, bison, pkgconfig

```suggestion
{ lib, stdenv, fetchFromGitHub, cmake, flex, bison, pkg-config
```
