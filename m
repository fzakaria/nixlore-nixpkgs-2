From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow-datasets: init at 4.4.0
Date: Sun, 09 Jan 2022 22:03:26 +0000
Message-ID: <154117.rc780837386@nixpkgs.nixlore.dev>
In-Reply-To: <154117.rc780832546@nixpkgs.nixlore.dev>
References: <154117@nixpkgs.nixlore.dev> <154117.rc780832546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154117#discussion_r780837386
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-datasets/default.nix b/pkgs/development/python-modules/tensorflow-datasets/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +    # Requires `pretty_midi` which is not packaged in `nixpkgs`.
> +    "tensorflow_datasets/audio/groove_test.py"
> +
> +    # Requires `crepe` which is not packaged in `nixpkgs`.
> +    "tensorflow_datasets/audio/nsynth_test.py"
> +
> +    # Requires multiple packages missing in `nixpkgs`.

Actually, after Dmitry noticed above that we do in fact have `bs4`, there are just two - changed the comment.
