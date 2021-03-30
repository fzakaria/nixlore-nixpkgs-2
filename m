From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pysonos: fix broken checkPhase
Date: Tue, 30 Mar 2021 09:09:49 +0000
Message-ID: <118027.rc603920362@nixpkgs.nixlore.dev>
In-Reply-To: <118027.patch.aae2d4cfa912@nixpkgs.nixlore.dev>
References: <118027@nixpkgs.nixlore.dev> <118027.patch.aae2d4cfa912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118027#discussion_r603920362
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysonos/default.nix b/pkgs/development/python-modules/pysonos/default.nix
> @@ -7,7 +7,7 @@
>  , ifaddr
>  
>  # Test dependencies
> -, pytest, pylint, flake8, graphviz
> +, pytestCheckHook, pylint, flake8, graphviz
>  , mock, sphinx, sphinx_rtd_theme
>  , requests-mock

Please clean up the test inputs. Most of them (pylint, flake8, graphviz, sphinx) are unnecessary.

Also, please migrate to one argument per line.
