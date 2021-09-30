From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] KDE-frameworks: 5.85 -> 5.86
Date: Thu, 30 Sep 2021 15:25:11 +0000
Message-ID: <137669.rc719519563@nixpkgs.nixlore.dev>
In-Reply-To: <137669.patch.e560eed650f1@nixpkgs.nixlore.dev>
References: <137669@nixpkgs.nixlore.dev> <137669.patch.e560eed650f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137669#discussion_r719519563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kio/default.nix b/pkgs/development/libraries/kde-frameworks/kio/default.nix
> @@ -1,23 +1,27 @@
>  {
> -  mkDerivation, fetchpatch,
> -  util-linux, extra-cmake-modules, kdoctools, qttools,
> +  stdenv, lib, mkDerivation, fetchpatch,
> +  extra-cmake-modules, kdoctools, qttools,
> +  acl, attr, libkrb5, util-linux ? null,

```suggestion
  acl, attr, libkrb5, util-linux,
```
