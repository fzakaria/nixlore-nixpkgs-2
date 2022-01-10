From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow-datasets: init at 4.4.0
Date: Mon, 10 Jan 2022 01:04:36 +0000
Message-ID: <154117.rc780856491@nixpkgs.nixlore.dev>
In-Reply-To: <154117.rc780832793@nixpkgs.nixlore.dev>
References: <154117@nixpkgs.nixlore.dev> <154117.rc780832793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154117#discussion_r780856491
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-datasets/default.nix b/pkgs/development/python-modules/tensorflow-datasets/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +    # Requires `tensorflow_docs` which is not packaged in `nixpkgs` and the test is for documentation anyway.
> +    "tensorflow_datasets/scripts/documentation/build_api_docs_test.py"
> +
> +    # Not a test, should not be executed.
> +    "tensorflow_datasets/testing/test_utils.py"
> +
> +    # Require `gcld3` and `nltk.punkt` which are not packaged in `nixpkgs`.

ah ok makes sense!
