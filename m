From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Fri, 31 Mar 2023 09:14:29 +0000
Message-ID: <187032.rc1154234099@nixpkgs.nixlore.dev>
In-Reply-To: <187032.rc1150620755@nixpkgs.nixlore.dev>
References: <187032@nixpkgs.nixlore.dev> <187032.rc1150620755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187032#discussion_r1154234099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -0,0 +1,192 @@
> [...]
> +    ipython
> +    ffmpeg
> +    vega_datasets
> +    boto3
> +   ];
> +
> +  # Add pytest hook skipping tests that access network, marking them as "Expected fail" (xfail)
> +  # We additionally xfail FileNotFoundError, as gradio often fail to upload test files to pypi.

Could we fetch them separately? Python is very brittle and we really would like to run tests
