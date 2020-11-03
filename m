From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add md4c, pymd4c and mdpo packages
Date: Tue, 03 Nov 2020 22:08:19 +0000
Message-ID: <102668.rc516984009@nixpkgs.nixlore.dev>
In-Reply-To: <102668.patch.8301ae9f7b67@nixpkgs.nixlore.dev>
References: <102668@nixpkgs.nixlore.dev> <102668.patch.8301ae9f7b67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668#discussion_r516984009
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymd4c/default.nix b/pkgs/development/python-modules/pymd4c/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv
> +, pkgs
> +, buildPythonPackage
> +, fetchPypi
> +, python3Packages

avoid importing from other python package sets
```suggestion
```
