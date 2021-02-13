From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codespell: enable tests
Date: Sat, 13 Feb 2021 10:34:23 +0000
Message-ID: <112949.rc575651168@nixpkgs.nixlore.dev>
In-Reply-To: <112949.patch.a4ea4d268972@nixpkgs.nixlore.dev>
References: <112949@nixpkgs.nixlore.dev> <112949.patch.a4ea4d268972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112949#discussion_r575651168
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/codespell/default.nix b/pkgs/development/python-modules/codespell/default.nix
> @@ -1,31 +1,31 @@
> [...]
> -    pytest --pyargs codespell_lib.tests -k "not test_command"
> +  checkInputs = [ aspell-python chardet pytestCheckHook pytest-cov pytest-dependency ];
> +
> +  preCheck = ''
> +    export ASPELL_CONF="dict-dir ${aspellDicts.en}/lib/aspell"
>    '';
>  
> +  # tries to run not rully installed script

`s/rully/fully/`
