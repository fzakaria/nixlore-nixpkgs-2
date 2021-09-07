From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] use buildcatrust to generate trust stores
Date: Tue, 07 Sep 2021 11:35:04 +0000
Message-ID: <136777.rc703430561@nixpkgs.nixlore.dev>
In-Reply-To: <136777.rc702457951@nixpkgs.nixlore.dev>
References: <136777@nixpkgs.nixlore.dev> <136777.rc702457951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136777#discussion_r703430561
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildcatrust/default.nix b/pkgs/development/python-modules/buildcatrust/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "sha256:0s0m0fy943dakw9cbd40h46qmrhhgrcp292kppyb34m6y27sbagy";
> +  };
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +  disabledTestPaths = [
> +    "buildcatrust/tests/test_nonhermetic.py"

Done.
