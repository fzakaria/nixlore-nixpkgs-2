From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjfx-modular-sdk, openjfx-sdk: add OpenJFX SDK
Date: Sun, 28 Feb 2021 05:59:52 +0000
Message-ID: <114559.rc584239820@nixpkgs.nixlore.dev>
In-Reply-To: <114559.rc584164299@nixpkgs.nixlore.dev>
References: <114559@nixpkgs.nixlore.dev> <114559.rc584164299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114559#discussion_r584239820
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/11.nix b/pkgs/development/compilers/openjdk/openjfx/11.nix
> @@ -67,47 +67,73 @@ let
> [...]
> +
> +    installPhase = ''
> +      cp -r build/sdk $out
> +    '';
> +
> +    meta = with lib; {
> +      homepage = "http://openjdk.java.net/projects/openjfx/";
> +      license = licenses.gpl2;

GPL v2 only, with Classpath exception

https://gluonhq.com/products/javafx/
https://github.com/openjdk/jfx
https://github.com/openjdk/jfx/blob/master/modules/javafx.base/src/main/java/javafx/beans/DefaultProperty.java

Updated the license info.
