From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] use buildcatrust to generate trust stores
Date: Sun, 05 Sep 2021 18:06:58 +0000
Message-ID: <136777.rc702457951@nixpkgs.nixlore.dev>
In-Reply-To: <136777.patch.44c4fd09a167@nixpkgs.nixlore.dev>
References: <136777@nixpkgs.nixlore.dev> <136777.patch.44c4fd09a167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136777#discussion_r702457951
X-GitHub-Login: mweinelt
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

Add a comment, why you disabled those tests, please.
