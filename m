From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.tcxreader: init at 0.4.1
Date: Tue, 06 Sep 2022 16:13:10 +0000
Message-ID: <190004.rc963912735@nixpkgs.nixlore.dev>
In-Reply-To: <190004.rc963874482@nixpkgs.nixlore.dev>
References: <190004@nixpkgs.nixlore.dev> <190004.rc963874482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190004#discussion_r963912735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tcxreader/default.nix b/pkgs/development/python-modules/tcxreader/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, pytestCheckHook
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "tcxreader";
> +  version = "0.4.1";
> +  format = "setuptools";

this can stay
