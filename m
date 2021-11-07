From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lingua-franca: init with 0.1.0
Date: Sun, 07 Nov 2021 21:31:35 +0000
Message-ID: <144794.rc744319149@nixpkgs.nixlore.dev>
In-Reply-To: <144794.patch.c7f2520b2a2e@nixpkgs.nixlore.dev>
References: <144794@nixpkgs.nixlore.dev> <144794.patch.c7f2520b2a2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144794#discussion_r744319149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/lingua-franca/default.nix b/pkgs/development/compilers/lingua-franca/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, pkgs, stdenv, jdk11_headless, ... }:
> +stdenv.mkDerivation {

```suggestion
{ lib, pkgs, stdenv, jdk11_headless }:

stdenv.mkDerivation {
```
