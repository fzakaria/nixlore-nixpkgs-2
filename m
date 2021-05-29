From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gios: init at 1.0.1
Date: Sat, 29 May 2021 13:17:36 +0000
Message-ID: <123171.rc641937671@nixpkgs.nixlore.dev>
In-Reply-To: <123171.rc641841036@nixpkgs.nixlore.dev>
References: <123171@nixpkgs.nixlore.dev> <123171.rc641841036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123171#discussion_r641937671
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gios/default.nix b/pkgs/development/python-modules/gios/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, pytestCheckHook
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "gios";
> +  version = "1.0.1";
> +  disabled = pythonOlder "3.7";

The tests for Home Assistant will start to work when Home Assistant is updated to 2021.6.0. Thus, this PR is marked as "on hold".
