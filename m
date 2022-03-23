From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyside2: make qtwebengine optional
Date: Wed, 23 Mar 2022 03:15:03 +0000
Message-ID: <165042.rc832809643@nixpkgs.nixlore.dev>
In-Reply-To: <165042.patch.ce9ac71d424c@nixpkgs.nixlore.dev>
References: <165042@nixpkgs.nixlore.dev> <165042.patch.ce9ac71d424c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165042#discussion_r832809643
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside2/default.nix b/pkgs/development/python-modules/pyside2/default.nix
> @@ -1,5 +1,6 @@
>  { python, fetchurl, lib, stdenv,
> -  cmake, ninja, qt5, shiboken2 }:
> +  cmake, ninja, qt5, shiboken2,
> +  enableQtwebengine ? true }:

```suggestion
, cmake, ninja, qt5, shiboken2,
, enableQtwebengine ? true
}:
```
