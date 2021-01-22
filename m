From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cxxopts: init at 2.2.1
Date: Fri, 22 Jan 2021 10:05:03 +0000
Message-ID: <110441.rc562521980@nixpkgs.nixlore.dev>
In-Reply-To: <110441.patch.c4d9c37cb788@nixpkgs.nixlore.dev>
References: <110441@nixpkgs.nixlore.dev> <110441.patch.c4d9c37cb788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110441#discussion_r562521980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cxxopts/default.nix b/pkgs/development/libraries/cxxopts/default.nix
> @@ -0,0 +1,27 @@
> +{ cmake, fetchFromGitHub, icu, lib, pkg-config, stdenv, enableUnicodeHelp ? false }:
> +
> +stdenv.mkDerivation rec {
> +  name = "cxxopts";
> +  version = "2.2.1";
> +
> +  doCheck = true;

```suggestion
```
