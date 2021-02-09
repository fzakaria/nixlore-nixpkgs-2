From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyxbe: init at 0.0.2, python3Packages.angr: init at 9.0.5739
Date: Tue, 09 Feb 2021 23:26:17 +0000
Message-ID: <112434.rc573324562@nixpkgs.nixlore.dev>
In-Reply-To: <112434.rc572390411@nixpkgs.nixlore.dev>
References: <112434@nixpkgs.nixlore.dev> <112434.rc572390411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112434#discussion_r573324562
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxbe/default.nix b/pkgs/development/python-modules/pyxbe/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, fetchFromGitHub
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyxbe";
> +  # https://github.com/mborgerson/pyxbe/issues/10
> +  version = "20210208-unstable";

Yes, there are release. The last release was done in January 2020 and the the repo contains 8 commits which add new features.

Set it to the current release as the `cle` tests are passing.
