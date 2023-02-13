From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide: Add `meta.pkgConfigModules` to a few packages
Date: Mon, 13 Feb 2023 16:10:07 +0000
Message-ID: <215844.rc1104693832@nixpkgs.nixlore.dev>
In-Reply-To: <215844.rc1103933238@nixpkgs.nixlore.dev>
References: <215844@nixpkgs.nixlore.dev> <215844.rc1103933238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215844#discussion_r1104693832
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -338,12 +339,33 @@ stdenv.mkDerivation {
> [...]
> +      "Qt5OpenGL"
> +      "Qt5OpenGLExtensions"
> +      "Qt5PrintSupport"
> +      #"Qt5Qml"
> +      #"Qt5QmlModels"
> +      #"Qt5Quick"
> +      #"Qt5QuickTest"
> +      #"Qt5QuickWidgets"

Yeah sorry there is not a comment. The issue is that these are listed in the JSON file but don't seem to be inside the package.
