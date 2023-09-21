From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Thu, 21 Sep 2023 20:41:23 +0000
Message-ID: <255998.rc1333580023@nixpkgs.nixlore.dev>
In-Reply-To: <255998.rc1332281620@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev> <255998.rc1332281620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#discussion_r1333580023
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -540,18 +573,19 @@ in buildPythonPackage {
>      hello = tf.constant("Hello, world!")
>      tf.print(hello)
>  
> +    # need to move keras-based test to keras package

https://github.com/NixOS/nixpkgs/assets/226872/0cf5e2fe-c568-48d6-b8f6-4ea09c922f71

on second thought, the test runs perfectly fine on TF 2.13.0 without modification
