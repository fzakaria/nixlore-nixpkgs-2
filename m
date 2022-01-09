From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow-datasets: init at 4.4.0
Date: Sun, 09 Jan 2022 21:16:06 +0000
Message-ID: <154117.rc780832793@nixpkgs.nixlore.dev>
In-Reply-To: <154117.patch.5ee24d78aeaf@nixpkgs.nixlore.dev>
References: <154117@nixpkgs.nixlore.dev> <154117.patch.5ee24d78aeaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154117#discussion_r780832793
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

I can't find gcld3 but isn't [this nltk](https://search.nixos.org/packages?channel=21.11&from=0&size=50&buckets=%7B%22package_attr_set%22%3A%5B%22python39Packages%22%5D%2C%22package_license_set%22%3A%5B%5D%2C%22package_maintainers_set%22%3A%5B%5D%2C%22package_platforms%22%3A%5B%5D%7D&sort=relevance&type=packages&query=nltk)? Is there something about the punkt submodule that doesn't work?
