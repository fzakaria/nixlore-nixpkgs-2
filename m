From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pysonos: fix broken checkPhase
Date: Tue, 30 Mar 2021 12:16:01 +0000
Message-ID: <118027.rc604040915@nixpkgs.nixlore.dev>
In-Reply-To: <118027.rc603920362@nixpkgs.nixlore.dev>
References: <118027@nixpkgs.nixlore.dev> <118027.rc603920362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118027#discussion_r604040915
X-GitHub-Login: elohmeier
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

Thanks, done
