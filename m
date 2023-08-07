From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Mon, 07 Aug 2023 23:36:01 +0000
Message-ID: <245670.rc1286464692@nixpkgs.nixlore.dev>
In-Reply-To: <245670.rc1285538371@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.rc1285538371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1286464692
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nbqa/default.nix b/pkgs/tools/misc/nbqa/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    "test_mypy_works" # Unknown why this is failing
> +    "test_running_in_different_dir_works" # Unknown why this is failing
> +    "test_unable_to_reconstruct_message_pythonpath" # Unknown why this is failing
> +    "test_with_subcommand" # Unknown why this is failing
> +  ];
> +
> +  disabledTestPaths = [
> +    "tests/test_include_exclude.py" # Unknown why these are failing

Thank you!
