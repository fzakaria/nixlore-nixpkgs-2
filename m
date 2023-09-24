From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Sun, 24 Sep 2023 21:29:00 +0000
Message-ID: <255998.rc1335248027@nixpkgs.nixlore.dev>
In-Reply-To: <255998.rc1332281175@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev> <255998.rc1332281175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#discussion_r1335248027
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -529,7 +562,7 @@ in buildPythonPackage {
>    # TEST_PACKAGES in tensorflow/tools/pip_package/setup.py
>    nativeCheckInputs = [
>      dill
> -    keras
> +    # keras

Yeah, imho `propagatedBuildInputs` should contain only and exactly what is necessary to install the package
