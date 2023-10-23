From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Mon, 23 Oct 2023 22:26:43 +0000
Message-ID: <255998.rc1369323915@nixpkgs.nixlore.dev>
In-Reply-To: <255998.patch.b44bcba394c3@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev> <255998.patch.b44bcba394c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#discussion_r1369323915
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -529,29 +567,26 @@ in buildPythonPackage {
>    # TEST_PACKAGES in tensorflow/tools/pip_package/setup.py
>    nativeCheckInputs = [
>      dill
> -    keras
>      portpicker
>      tblib
>    ];
> +  # TODO write simple test without keras, or reactivate upstream tests

It looks like this is done now? AFAICT the test case below doesn't include any keras.
