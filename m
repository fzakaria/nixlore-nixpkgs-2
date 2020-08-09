From: "glaebhoerl" <glaebhoerl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: 4.11.0 -> 4.12.4
Date: Sun, 09 Aug 2020 12:07:23 +0000
Message-ID: <95002.rc467575790@nixpkgs.nixlore.dev>
In-Reply-To: <95002.patch.0ca7065ca7ba@nixpkgs.nixlore.dev>
References: <95002@nixpkgs.nixlore.dev> <95002.patch.0ca7065ca7ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95002#discussion_r467575790
X-GitHub-Login: glaebhoerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
> @@ -1,5 +1,5 @@
>  { mkDerivation, lib, fetchurl, fetchgit, fetchpatch
> -, qtbase, qtquickcontrols, qtscript, qtdeclarative, qmake, llvmPackages_8
> +, qtbase, qtquickcontrols, qtscript, qtdeclarative, qmake, llvmPackages_10

AFAICT, upstream is also on 10 now
