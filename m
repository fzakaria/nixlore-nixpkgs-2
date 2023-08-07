From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Mon, 07 Aug 2023 08:19:29 +0000
Message-ID: <245670.rc1285538371@nixpkgs.nixlore.dev>
In-Reply-To: <245670.patch.ba9b639ddd50@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.patch.ba9b639ddd50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1285538371
X-GitHub-Login: natsukium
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

```suggestion
    # test data not found
    "test_black_multiple_files"
    "test_black_return_code"
    "test_grep"
    "test_jupytext_on_folder"
    "test_mypy_works"
    "test_running_in_different_dir_works"
    "test_unable_to_reconstruct_message_pythonpath"
    "test_with_subcommand"
  ];

  disabledTestPaths = [
    # test data not found
    "tests/test_include_exclude.py"
```

Please describe the error.
