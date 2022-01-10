From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow-datasets: init at 4.4.0
Date: Mon, 10 Jan 2022 01:04:02 +0000
Message-ID: <154117.rc780856418@nixpkgs.nixlore.dev>
In-Reply-To: <154117.rc780832406@nixpkgs.nixlore.dev>
References: <154117@nixpkgs.nixlore.dev> <154117.rc780832406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154117#discussion_r780856418
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-datasets/corruptions.patch b/pkgs/development/python-modules/tensorflow-datasets/corruptions.patch
> @@ -0,0 +1,22 @@
> [...]
> +--- a/tensorflow_datasets/image_classification/corruptions.py
> ++++ b/tensorflow_datasets/image_classification/corruptions.py
> +@@ -35,7 +35,7 @@ FROST_FILENAMES = []
> + 
> + 
> + def _imagemagick_bin():
> +-  return 'imagemagick'  # pylint: disable=unreachable
> ++  return 'convert'  # pylint: disable=unreachable

Ah ok, got it! Seems like it's also flagged as unreachable code by pylint anyhow.
