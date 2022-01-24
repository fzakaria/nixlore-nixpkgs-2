From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkdocs: move to python3Packages.mkdocs and 1.2.1 -> 1.2.3
Date: Mon, 24 Jan 2022 13:53:54 +0000
Message-ID: <156347.rc790764280@nixpkgs.nixlore.dev>
In-Reply-To: <156347.rc790753834@nixpkgs.nixlore.dev>
References: <156347@nixpkgs.nixlore.dev> <156347.rc790753834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156347#discussion_r790764280
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs/default.nix b/pkgs/development/python-modules/mkdocs/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  checkInputs = [
> +    Babel
> +    mock
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlagsArray = [ "mkdocs/tests/*.py" ];

It's not though, because the tests do not start with `test_*.py`. All the test in mkdocs are named `*_tests.py`
