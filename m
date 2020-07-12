From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wheel: 0.33.6 -> 0.34.2
Date: Sun, 12 Jul 2020 15:20:15 +0000
Message-ID: <92944.rc453329648@nixpkgs.nixlore.dev>
In-Reply-To: <92944.rc453275489@nixpkgs.nixlore.dev>
References: <92944@nixpkgs.nixlore.dev> <92944.rc453275489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92944#discussion_r453329648
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wheel/default.nix b/pkgs/development/python-modules/wheel/default.nix
> @@ -1,41 +1,48 @@
> [...]
> -, buildPythonPackage
> -, fetchFromGitHub
> -, pytest
> -, pytestcov
> -, coverage
> -, jsonschema
> -, bootstrapped-pip
> +{ lib, buildPythonPackage, fetchFromGitHub

ok, force-pushed
