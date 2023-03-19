From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycddl: init at 0.4.0
Date: Sun, 19 Mar 2023 22:09:36 +0000
Message-ID: <221220.rc1141480482@nixpkgs.nixlore.dev>
In-Reply-To: <221220.rc1141332340@nixpkgs.nixlore.dev>
References: <221220@nixpkgs.nixlore.dev> <221220.rc1141332340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221220#discussion_r1141480482
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycddl/default.nix b/pkgs/development/python-modules/pycddl/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, pytest-benchmark
> +, psutil
> +, cbor2
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pycddl";
> +  version = "0.4.0";

The latest version on PyPI remains 0.4.0 though I see there is something related to 0.4.1 in the upstream git repository.

Since the project does PyPI releases it seems like following PyPI makes more sense than grabbing tagged revisions directly from git.
