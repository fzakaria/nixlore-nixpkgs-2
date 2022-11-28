From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python27: switch to ActiveState's fork for Python 2
Date: Mon, 28 Nov 2022 09:45:35 +0000
Message-ID: <203428.rc1033323924@nixpkgs.nixlore.dev>
In-Reply-To: <203428.patch.d345fb250033@nixpkgs.nixlore.dev>
References: <203428@nixpkgs.nixlore.dev> <203428.patch.d345fb250033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203428#discussion_r1033323924
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -119,14 +121,6 @@ let
> [...]
>  
> -      # https://www.activestate.com/products/python/python-2-end-of-life-security-updates/
> -      ./CVE-2019-20907.patch
> -      ./CVE-2020-8492.patch
> -      ./CVE-2020-26116.patch
> -      ./CVE-2020-27619.patch
> -      ./CVE-2021-3177.patch
> -      ./CVE-2021-23336.patch

https://github.com/ActiveState/cpython/commit/dbdd1349d1972e9a3c788c2af060574c1e36323c
