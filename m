From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zinc: init at version 0.3.5
Date: Sun, 04 Dec 2022 21:44:04 +0000
Message-ID: <202764.rc1039034741@nixpkgs.nixlore.dev>
In-Reply-To: <202764.patch.18fc6612f571@nixpkgs.nixlore.dev>
References: <202764@nixpkgs.nixlore.dev> <202764.patch.18fc6612f571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202764#discussion_r1039034741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/zinc/default.nix b/pkgs/servers/search/zinc/default.nix
> @@ -0,0 +1,70 @@
> +{ lib, stdenv, fetchFromGitHub, pkgs, buildGoModule }:

```suggestion
{ lib, stdenv, fetchFromGitHub, buildGoModule }:
```
Please do not use pkgs here
