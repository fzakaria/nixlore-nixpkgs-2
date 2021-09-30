From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Thu, 30 Sep 2021 02:12:40 +0000
Message-ID: <137069.rc719006188@nixpkgs.nixlore.dev>
In-Reply-To: <137069.rc718714845@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.rc718714845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r719006188
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -369,14 +380,16 @@ in buildPythonPackage {
> [...]
>      grpcio
>      h5py
> +    Keras
>      keras-preprocessing
>      numpy
>      opt-einsum
>      protobuf
> +    python.pkgs.clang_5

Done in 33c833b5902bd118628ac661e512fd8185c24f44.
