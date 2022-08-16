From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nbclassic: fix build failure due to nodejs deps
Date: Tue, 16 Aug 2022 15:52:52 +0000
Message-ID: <186703.rc946962086@nixpkgs.nixlore.dev>
In-Reply-To: <186703.rc946691526@nixpkgs.nixlore.dev>
References: <186703@nixpkgs.nixlore.dev> <186703.rc946691526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186703#discussion_r946962086
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notebook-shim/default.nix b/pkgs/development/python-modules/notebook-shim/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, buildPythonPackage
> +, fetchFromGitHub
> +, jupyter_server
> +, pytestCheckHook
> +, pytest-tornasync
> +}:
> +buildPythonPackage rec {
> +  pname = "notebook_shim";

oh, somehow i missed that... done.
