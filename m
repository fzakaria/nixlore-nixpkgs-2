From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.remi: init at 2022.7.27
Date: Mon, 05 Sep 2022 14:15:42 +0000
Message-ID: <188518.rc962951834@nixpkgs.nixlore.dev>
In-Reply-To: <188518.patch.40e6f6378e18@nixpkgs.nixlore.dev>
References: <188518@nixpkgs.nixlore.dev> <188518.patch.40e6f6378e18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188518#discussion_r962951834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/remi/default.nix b/pkgs/development/python-modules/remi/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    substituteInPlace test/test_examples_app.py \
> +      --replace \
> +        "from mock_server_and_request import " \
> +        "from .mock_server_and_request import " \
> +      --replace \
> +        "from html_validator import " \
> +        "from .html_validator import "
> +    # Halves number of warnings

Warnings can be ignored but whatever. Lets see if things work.
