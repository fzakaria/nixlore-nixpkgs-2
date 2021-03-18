From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomobile: init at 2020-06-22
Date: Thu, 18 Mar 2021 14:06:25 +0000
Message-ID: <116747.rc596903785@nixpkgs.nixlore.dev>
In-Reply-To: <116747.patch.dd2a8245a151@nixpkgs.nixlore.dev>
References: <116747@nixpkgs.nixlore.dev> <116747.patch.dd2a8245a151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116747#discussion_r596903785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/gomobile/default.nix b/pkgs/development/mobile/gomobile/default.nix
> @@ -0,0 +1,65 @@
> +{ stdenv, lib, fetchgit, buildGoPackage, makeWrapper, xcodeenv, androidenv }:
> +
> +{ xcodeWrapperArgs ? { }
> +, xcodeWrapper ? xcodeenv.composeXcodeWrapper xcodeWrapperArgs
> +, androidPkgs ? androidenv.androidPkgs_9_0.androidsdk }:
> +
> +let
> +  inherit (stdenv) isDarwin;

```suggestion
```
