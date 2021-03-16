From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dateparser: run tests
Date: Tue, 16 Mar 2021 12:50:09 +0000
Message-ID: <115843.rc595137647@nixpkgs.nixlore.dev>
In-Reply-To: <115843.rc595027498@nixpkgs.nixlore.dev>
References: <115843@nixpkgs.nixlore.dev> <115843.rc595027498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115843#discussion_r595137647
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dateparser/default.nix b/pkgs/development/python-modules/dateparser/default.nix
> @@ -1,61 +1,54 @@
> [...]
> +  checkInputs = [
> +    parameterized
> +    pytestCheckHook
> +    GitPython
> +    ruamel_yaml
> +  ];
> +
> +  pytestFlagsArray = [ "tests" ];

Without it. some tests from `dateparser_scripts/` are executed. I could use `disabledTestPaths` instead.
