From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python27: switch to ActiveState's fork for Python 2
Date: Mon, 28 Nov 2022 09:44:34 +0000
Message-ID: <203428.rc1033322844@nixpkgs.nixlore.dev>
In-Reply-To: <203428.patch.d345fb250033@nixpkgs.nixlore.dev>
References: <203428@nixpkgs.nixlore.dev> <203428.patch.d345fb250033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203428#discussion_r1033322844
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -119,14 +121,6 @@ let
>        # Backport from CPython 3.8 of a good list of tests to run for PGO.
>        ./profile-task.patch
>  
> -      # https://www.activestate.com/products/python/python-2-end-of-life-security-updates/
> -      ./CVE-2019-20907.patch
> -      ./CVE-2020-8492.patch
> -      ./CVE-2020-26116.patch

https://github.com/ActiveState/cpython/commit/15b0c6352e2d1620ee9f6973be0e099bf64f59af
