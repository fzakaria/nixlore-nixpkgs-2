From: "jmgilman" <jmgilman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dunamai: init at 1.10.0
Date: Sat, 19 Mar 2022 15:14:57 +0000
Message-ID: <164784.rc830494632@nixpkgs.nixlore.dev>
In-Reply-To: <164784.rc830464359@nixpkgs.nixlore.dev>
References: <164784@nixpkgs.nixlore.dev> <164784.rc830464359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164784#discussion_r830494632
X-GitHub-Login: jmgilman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dunamai/default.nix b/pkgs/development/python-modules/dunamai/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, packaging
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "dunamai";
> +  version = "1.10.0";
> +  format = "pyproject";

Is it pretty standard to enforce minimum versions by disabling the package? Just trying to learn proper decorum for my future contributions :) Thanks for the tip.
