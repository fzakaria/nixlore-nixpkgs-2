From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.cctz: fix build
Date: Fri, 09 Sep 2022 22:34:23 +0000
Message-ID: <180325.rc967522159@nixpkgs.nixlore.dev>
In-Reply-To: <180325.patch.fee7c835876b@nixpkgs.nixlore.dev>
References: <180325@nixpkgs.nixlore.dev> <180325.patch.fee7c835876b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180325#discussion_r967522159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cctz/default.nix b/pkgs/development/libraries/cctz/default.nix
> @@ -1,4 +1,6 @@
> -{ lib, stdenv, fetchFromGitHub, darwin }:
> +{ lib, stdenv, fetchFromGitHub, darwin
> +, enableStatic ? stdenv.targetPlatform.isStatic
> +}:

```suggestion
{ lib, stdenv, fetchFromGitHub, Foundation }:
```
