From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp: remove trustme test dependency
Date: Sat, 21 May 2022 09:10:16 +0000
Message-ID: <173809.rc878672344@nixpkgs.nixlore.dev>
In-Reply-To: <173809.rc878583267@nixpkgs.nixlore.dev>
References: <173809@nixpkgs.nixlore.dev> <173809.rc878583267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173809#discussion_r878672344
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -67,7 +66,6 @@ buildPythonPackage rec {
>      pytest-mock
>      pytestCheckHook
>      re-assert

Ah, interesting. I checked `setup.cfg` and found no sign of it, and saw that the tests still passed. But I didn't go into the tests themselves.

I've added the same test as in `pyopenssl`, with a comment so folks can re-add this one on darwin when it is fixed.
