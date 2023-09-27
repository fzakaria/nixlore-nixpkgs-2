From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pytest-postgresql: init at 5.0.0
Date: Wed, 27 Sep 2023 23:12:15 +0000
Message-ID: <257714.rc1339322485@nixpkgs.nixlore.dev>
In-Reply-To: <257714.patch.46dfdf0c8370@nixpkgs.nixlore.dev>
References: <257714@nixpkgs.nixlore.dev> <257714.patch.46dfdf0c8370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257714#discussion_r1339322485
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-postgresql/default.nix b/pkgs/development/python-modules/pytest-postgresql/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    postgresql
> +    pytestCheckHook
> +  ];
> +  pytestFlagsArray = [
> +    "-p"
> +    "no:postgresql"
> +  ];
> +  disabledTestPaths = [ "tests/docker/test_noproc_docker.py" ];  # required Docker

```suggestion
  disabledTestPaths = [ "tests/docker/test_noproc_docker.py" ];  # requires Docker
```
