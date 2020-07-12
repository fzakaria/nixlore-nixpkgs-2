From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wheel: 0.33.6 -> 0.34.2
Date: Sun, 12 Jul 2020 06:37:44 +0000
Message-ID: <92944.rc453275489@nixpkgs.nixlore.dev>
In-Reply-To: <92944.patch.60f3371e2459@nixpkgs.nixlore.dev>
References: <92944@nixpkgs.nixlore.dev> <92944.patch.60f3371e2459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92944#discussion_r453275489
X-GitHub-Login: FRidh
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

keep one item per line as it was
