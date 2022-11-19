From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pylint: 2.14.5 -> 2.15.5
Date: Sat, 19 Nov 2022 05:17:33 +0000
Message-ID: <201080.rc1027037067@nixpkgs.nixlore.dev>
In-Reply-To: <201080.rc1027027219@nixpkgs.nixlore.dev>
References: <201080@nixpkgs.nixlore.dev> <201080.rc1027027219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201080#discussion_r1027037067
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astroid/default.nix b/pkgs/development/python-modules/astroid/default.nix
> @@ -45,11 +41,7 @@ buildPythonPackage rec {
> [...]
>    checkInputs = [
>      pytestCheckHook
> -  ];
> -
> -  disabledTests = [
> -    # AssertionError: Lists differ: ['ABC[16 chars]yBase', 'Final', 'Generic', 'MyProtocol', 'Protocol', 'object'] != ['ABC[16 chars]yBase', 'Final', 'Generic', 'MyProtocol', 'object']
> -    "test_mro_typing_extensions"
> +    typing-extensions # see https://github.com/PyCQA/astroid/issues/1585

Fixed.
