From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixops: unbreak
Date: Thu, 11 Mar 2021 15:21:57 +0000
Message-ID: <115779.rc592451921@nixpkgs.nixlore.dev>
In-Reply-To: <115779.rc591586529@nixpkgs.nixlore.dev>
References: <115779@nixpkgs.nixlore.dev> <115779.rc591586529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115779#discussion_r592451921
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dateparser/0.x.nix b/pkgs/development/python-modules/dateparser/0.x.nix
> @@ -0,0 +1,55 @@
> [...]
> +    parameterized
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlagsArray = [ "tests" ];
> +
> +  disabledTestPaths = [
> +    "tests/test_dateparser_data_integrity.py" # ImportError: No module named ruamel.yaml

I think this predated it.

It's totally plausible I wanted to avoid a dependency on raumel.yaml
