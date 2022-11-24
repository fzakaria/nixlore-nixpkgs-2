From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtwebengine: build using python3
Date: Thu, 24 Nov 2022 11:25:59 +0000
Message-ID: <202632.rc1031401663@nixpkgs.nixlore.dev>
In-Reply-To: <202632.rc1031308359@nixpkgs.nixlore.dev>
References: <202632@nixpkgs.nixlore.dev> <202632.rc1031308359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202632#discussion_r1031401663
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.12/default.nix b/pkgs/development/libraries/qt-5/5.12/default.nix
> @@ -205,6 +205,7 @@ let
>        qtwayland = callPackage ../modules/qtwayland.nix {};
>        qtwebchannel = callPackage ../modules/qtwebchannel.nix {};
>        qtwebengine = callPackage ../modules/qtwebengine.nix {
> +        python = python2;

When python2 gets marked as insecure, these will also drop anyway (by default).
