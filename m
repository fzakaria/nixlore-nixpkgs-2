From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3packages.sip: 4.19.24 -> 5.5.0.dev2010041444
Date: Sat, 10 Oct 2020 07:37:22 +0000
Message-ID: <100129.rc502759645@nixpkgs.nixlore.dev>
In-Reply-To: <100129.patch.b80cc24ba963@nixpkgs.nixlore.dev>
References: <100129@nixpkgs.nixlore.dev> <100129.patch.b80cc24ba963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100129#discussion_r502759645
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip/default.nix b/pkgs/development/python-modules/sip/default.nix
> @@ -1,44 +1,41 @@
> [...]
> +{ lib
> +, fetchurl
> +, buildPythonPackage
> +, isPyPy
> +, packaging
> +, toml
> +, pythonOlder
> +, python

unused `python`
