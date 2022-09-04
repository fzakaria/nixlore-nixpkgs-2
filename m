From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.galois: 0.0.32 -> 0.1.1
Date: Sun, 04 Sep 2022 18:22:23 +0000
Message-ID: <189497.rc962351369@nixpkgs.nixlore.dev>
In-Reply-To: <189497.rc962301894@nixpkgs.nixlore.dev>
References: <189497@nixpkgs.nixlore.dev> <189497.rc962301894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189497#discussion_r962351369
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/galois/default.nix b/pkgs/development/python-modules/galois/default.nix
> @@ -1,5 +1,6 @@
>  { lib
>  , buildPythonPackage
> +, setuptools_scm

Yes, aliases are the way to deprecate attributes. There is an `allowAliases` switch in `nixpkgs.config` that one can use to disallow aliases and notice these breakages earlier.
