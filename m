From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyxbe: init at 0.0.2, python3Packages.angr: init at 9.0.5739
Date: Mon, 05 Apr 2021 21:14:08 +0000
Message-ID: <112434.rc607338583@nixpkgs.nixlore.dev>
In-Reply-To: <112434.patch.b2ca9d14afc1@nixpkgs.nixlore.dev>
References: <112434@nixpkgs.nixlore.dev> <112434.patch.b2ca9d14afc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112434#discussion_r607338583
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxbe/default.nix b/pkgs/development/python-modules/pyxbe/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, buildPythonPackage
> +, fetchFromGitHub
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyxbe";
> +  version = "0.0.2";

You probably want to get a more recent "version": bug fixes were added to `master` without tags on GH (see https://github.com/mborgerson/pyxbe/commits/master).
Here is what I have: https://github.com/angr/nixpkgs/blob/master/pkgs/python-modules/pyxbe/default.nix .

As I wrote this comment, I realised that a `0.0.3` has been published "recently" on https://pypi.org/project/pyxbe/ , but AFAICT, without the tests.
