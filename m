From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtwebengine: build using python3
Date: Thu, 24 Nov 2022 09:53:17 +0000
Message-ID: <202632.rc1031308359@nixpkgs.nixlore.dev>
In-Reply-To: <202632.patch.523a65c91e2f@nixpkgs.nixlore.dev>
References: <202632@nixpkgs.nixlore.dev> <202632.patch.523a65c91e2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202632#discussion_r1031308359
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.12/default.nix b/pkgs/development/libraries/qt-5/5.12/default.nix
> @@ -205,6 +205,7 @@ let
>        qtwayland = callPackage ../modules/qtwayland.nix {};
>        qtwebchannel = callPackage ../modules/qtwebchannel.nix {};
>        qtwebengine = callPackage ../modules/qtwebengine.nix {
> +        python = python2;

This should be a good reason for accelerating https://github.com/NixOS/nixpkgs/issues/201765
