From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Wed, 04 May 2022 21:00:09 +0000
Message-ID: <169296.rc865381746@nixpkgs.nixlore.dev>
In-Reply-To: <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r865381746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
> @@ -0,0 +1,335 @@
> [...]
> +# TODO(milahu) add optional dependencies? Qt6QmlCompilerPlus Qt6Designer
> +
> +qtModule rec {
> +  pname = "qtwebengine";
> +  qtInputs = [ qtdeclarative qtwebchannel qtwebsockets qtpositioning ];
> +  nativeBuildInputs = [
> +    bison
> +    coreutils

```suggestion
```
part of stdenv
