From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Thu, 21 Sep 2023 13:21:33 +0000
Message-ID: <255998.rc1333048787@nixpkgs.nixlore.dev>
In-Reply-To: <255998.rc1332281620@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev> <255998.rc1332281620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#discussion_r1333048787
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -540,18 +573,19 @@ in buildPythonPackage {
>      hello = tf.constant("Hello, world!")
>      tf.print(hello)
>  
> +    # need to move keras-based test to keras package

I moved it here: https://github.com/NixOS/nixpkgs/pull/256470

Open to suggestions for a TF-only test.
