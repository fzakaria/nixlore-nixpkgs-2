From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Wed, 29 Sep 2021 16:57:54 +0000
Message-ID: <137069.rc718714845@nixpkgs.nixlore.dev>
In-Reply-To: <137069.patch.33c833b5902b@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.patch.33c833b5902b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r718714845
X-GitHub-Login: dotlambda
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

```suggestion
    clang_5
```
