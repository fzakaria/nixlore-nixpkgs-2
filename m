From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stim: init at 1.9.0
Date: Sun, 14 Aug 2022 22:02:53 +0000
Message-ID: <186671.rc945347840@nixpkgs.nixlore.dev>
In-Reply-To: <186671.patch.4ad43e6b4712@nixpkgs.nixlore.dev>
References: <186671@nixpkgs.nixlore.dev> <186671.patch.4ad43e6b4712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186671#discussion_r945347840
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stim/default.nix b/pkgs/development/python-modules/stim/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    # No pymatching
> +    "glue/sample/src/sinter/main_test.py"
> +    "glue/sample/src/sinter/decoding_test.py"
> +    "glue/sample/src/sinter/predict_test.py"
> +    "glue/sample/src/sinter/collection_test.py"
> +    "glue/sample/src/sinter/collection_work_manager.py"
> +    # Fails
> +    "glue/sample/src/sinter/worker_test.py"

Note the failing tests from this file are attempting to use `decoder='pymatching'`
