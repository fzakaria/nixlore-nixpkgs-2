From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp: remove trustme test dependency
Date: Fri, 20 May 2022 23:13:18 +0000
Message-ID: <173809.rc878591105@nixpkgs.nixlore.dev>
In-Reply-To: <173809.rc878583267@nixpkgs.nixlore.dev>
References: <173809@nixpkgs.nixlore.dev> <173809.rc878583267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173809#discussion_r878591105
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -67,7 +66,6 @@ buildPythonPackage rec {
>      pytest-mock
>      pytestCheckHook
>      re-assert

Agreed, trustme looks very much like an optional dependency of the test suite and this is the correct solution.

https://github.com/aio-libs/aiohttp/blob/cc6dc0c49f5d002485f9a3cdf9bc3127a3ac1388/tests/conftest.py#L14-L22
