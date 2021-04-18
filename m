From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyxbe: init at 0.0.2, python3Packages.angr: init at 9.0.5739
Date: Sun, 18 Apr 2021 22:15:19 +0000
Message-ID: <112434.rc615461858@nixpkgs.nixlore.dev>
In-Reply-To: <112434.rc610062021@nixpkgs.nixlore.dev>
References: <112434@nixpkgs.nixlore.dev> <112434.rc610062021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112434#discussion_r615461858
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
> +  version = "20210110-${lib.strings.substring 0 7 rev}";
> +  rev = "a7ae1bb21b02a57783831eb080c1edbafaad1d5d";

Changed.
