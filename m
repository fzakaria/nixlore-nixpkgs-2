From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Sun, 24 Sep 2023 02:50:29 +0000
Message-ID: <255998.rc1335092407@nixpkgs.nixlore.dev>
In-Reply-To: <255998.patch.b44bcba394c3@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev> <255998.patch.b44bcba394c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#discussion_r1335092407
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -1,18 +1,18 @@
> [...]
> -, packaging, setuptools, wheel, keras, keras-preprocessing, google-pasta
> +, numpy, tensorboard, abseil-cpp, absl-py
> +, packaging, setuptools, wheel, keras-preprocessing, google-pasta
>  , opt-einsum, astunparse, h5py
>  , termcolor, grpcio, six, wrapt, protobuf-python, tensorflow-estimator-bin
>  , dill, flatbuffers-python, portpicker, tblib, typing-extensions
>  # Common deps
>  , git, pybind11, which, binutils, glibcLocales, cython, perl, coreutils

coreutils is unused and can be removed
