From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycddl: init at 0.4.0
Date: Mon, 27 Mar 2023 13:20:34 +0000
Message-ID: <221220.rc1149228776@nixpkgs.nixlore.dev>
In-Reply-To: <221220.rc1141332340@nixpkgs.nixlore.dev>
References: <221220@nixpkgs.nixlore.dev> <221220.rc1141332340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221220#discussion_r1149228776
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

From discussion on the dev channel, this means the upstream gitlab resources for the most recent release tag should be preferred if there are practical improvements that result (eg, the test suite being available).

The pycddl sdist on PyPI includes the test suite (indeed, a lot of the Nix expression here is _disabling_ parts of the test suite) and the v0.4.1 release has no meaningful user-facing changes compared to v0.4.0 so I think it makes sense to stick with v0.4.0 from PyPI.
