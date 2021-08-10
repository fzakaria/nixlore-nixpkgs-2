From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.class-registry: 2.1.2 -> 3.0.5
Date: Tue, 10 Aug 2021 21:36:43 +0000
Message-ID: <133343.rc686339013@nixpkgs.nixlore.dev>
In-Reply-To: <133343.rc686333208@nixpkgs.nixlore.dev>
References: <133343@nixpkgs.nixlore.dev> <133343.rc686333208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133343#discussion_r686339013
X-GitHub-Login: SuperSandro2000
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

A python package is duplicated. We just need to remove the duplicated package and then it should just work.
