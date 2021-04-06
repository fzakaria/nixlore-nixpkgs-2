From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyxbe: init at 0.0.2, python3Packages.angr: init at 9.0.5739
Date: Tue, 06 Apr 2021 14:10:02 +0000
Message-ID: <112434.rc607884536@nixpkgs.nixlore.dev>
In-Reply-To: <112434.rc607338583@nixpkgs.nixlore.dev>
References: <112434@nixpkgs.nixlore.dev> <112434.rc607338583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112434#discussion_r607884536
X-GitHub-Login: fabaff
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

There is an open PR for tagged releases: https://github.com/mborgerson/pyxbe/issues/10

I will go with a commit for now.
