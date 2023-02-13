From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide: Add `meta.pkgConfigModules` to a few packages
Date: Mon, 13 Feb 2023 11:06:42 +0000
Message-ID: <215844.rc1104316144@nixpkgs.nixlore.dev>
In-Reply-To: <215844.rc1103933238@nixpkgs.nixlore.dev>
References: <215844@nixpkgs.nixlore.dev> <215844.rc1103933238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215844#discussion_r1104316144
X-GitHub-Login: roberth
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

We'll inevitably come back to this when changing the test to check for the completeness of the meta field. I'm not too worried about it, but next time an explanatory comment would be nice.
