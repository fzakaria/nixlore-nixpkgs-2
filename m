From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.class-registry: 2.1.2 -> 3.0.5
Date: Tue, 10 Aug 2021 21:25:38 +0000
Message-ID: <133343.rc686333208@nixpkgs.nixlore.dev>
In-Reply-To: <133343.patch.e45dd4bffe1d@nixpkgs.nixlore.dev>
References: <133343@nixpkgs.nixlore.dev> <133343.patch.e45dd4bffe1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133343#discussion_r686333208
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/class-registry/default.nix b/pkgs/development/python-modules/class-registry/default.nix
> @@ -1,32 +1,32 @@
> [...]
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, nose
> +, pythonOlder
>  }:
>  
>  buildPythonPackage rec {

This looks good but the only dependent package is now failing. If you are adding the v3 for your own use you may need to fork the package into v2 and v3. Otherwise please fix backblaze-b2.
