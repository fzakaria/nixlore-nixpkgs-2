From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Wed, 15 Dec 2021 15:19:52 +0000
Message-ID: <150595.rc769727517@nixpkgs.nixlore.dev>
In-Reply-To: <150595.patch.8dfa51682458@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev> <150595.patch.8dfa51682458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#discussion_r769727517
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qscintilla-qt4/default.nix b/pkgs/development/libraries/qscintilla-qt4/default.nix
> @@ -0,0 +1,70 @@
> +{ stdenv, lib, fetchurl, unzip
> +, qt4 ? null, qmake4Hook ? null
> +, withQt5 ? false, qtbase ? null, qtmacextras ? null, qmake ? null

This can drop the Qt5 support
```suggestion
```
