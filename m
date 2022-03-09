From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: init at 2022-1.0
Date: Wed, 09 Mar 2022 11:01:39 +0000
Message-ID: <163352.rc822531113@nixpkgs.nixlore.dev>
In-Reply-To: <163352.rc822188104@nixpkgs.nixlore.dev>
References: <163352@nixpkgs.nixlore.dev> <163352.rc822188104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163352#discussion_r822531113
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
> @@ -0,0 +1,52 @@
> +{ lib, stdenvNoCC, jdk11, makeWrapper, hicolor-icon-theme, fetchzip, fetchgit }:
> +
> +let
> +  pkgbuild = fetchgit {

Using unzip

```
unzip -j lib/ppgd-icones-4.0.jar icones/rfb64.png -d $out/share/icons/hicolor/64x64/apps
```

Also, is prefered that we store the icon in `share/icons/hicolor/64x64/apps` instead of just `share/pixmaps` ?
