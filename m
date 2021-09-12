From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] radian: init at 0.5.11 and provide radianWrapper
Date: Sun, 12 Sep 2021 18:22:50 +0000
Message-ID: <137555.rc706874882@nixpkgs.nixlore.dev>
In-Reply-To: <137555.patch.2981dfe5e2b5@nixpkgs.nixlore.dev>
References: <137555@nixpkgs.nixlore.dev> <137555.patch.2981dfe5e2b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137555#discussion_r706874882
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/wrapper-radian.nix b/pkgs/development/r-modules/wrapper-radian.nix
> @@ -0,0 +1,15 @@
> +{ lib, runCommand, R, recommendedPackages, packages, makeWrapper, radian }:

This file was adapted from the adjacent `wrapper-rstudio.nix`. It is a lot simpler since we don't need to deal with Qt.
