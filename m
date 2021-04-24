From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymetno: 0.8.2 -> 0.8.3
Date: Sat, 24 Apr 2021 01:37:41 +0000
Message-ID: <120465.rc619562350@nixpkgs.nixlore.dev>
In-Reply-To: <120465.rc619543552@nixpkgs.nixlore.dev>
References: <120465@nixpkgs.nixlore.dev> <120465.rc619543552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120465#discussion_r619562350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymetno/default.nix b/pkgs/development/python-modules/pymetno/default.nix
> @@ -8,15 +8,15 @@
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "PyMetno";
> -  version = "0.8.2";
> +  pname = "pymetno";

pname should match the name in python-packages.
