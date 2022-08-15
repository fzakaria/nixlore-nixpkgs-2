From: "ChrisPattison" <ChrisPattison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stim: init at 1.9.0
Date: Mon, 15 Aug 2022 14:47:25 +0000
Message-ID: <186671.rc945826034@nixpkgs.nixlore.dev>
In-Reply-To: <186671.rc945347840@nixpkgs.nixlore.dev>
References: <186671@nixpkgs.nixlore.dev> <186671.rc945347840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186671#discussion_r945826034
X-GitHub-Login: ChrisPattison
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

So it is. I missed this when going through the failure reasons. Comment changed appropriately
