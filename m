From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grcov: init at 0.8.7
Date: Thu, 24 Feb 2022 01:57:38 +0000
Message-ID: <160834.rc813484019@nixpkgs.nixlore.dev>
In-Reply-To: <160834.patch.e79a64629878@nixpkgs.nixlore.dev>
References: <160834@nixpkgs.nixlore.dev> <160834.patch.e79a64629878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160834#discussion_r813484019
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/grcov/default.nix b/pkgs/development/tools/misc/grcov/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +      "test_coveralls_works_with_just_service_name_and_job_id_args"
> +      "test_coveralls_works_with_just_token_arg"
> +      "test_integration"
> +      "test_integration_guess_single_file"
> +      "test_integration_zip_dir"
> +      "test_integration_zip_zip"
> +    ];
> +  skipFlag = test: "--skip " + test;

```suggestion
    skipFlag = test: "--skip " + test;
```
