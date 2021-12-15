From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Wed, 15 Dec 2021 17:09:13 +0000
Message-ID: <150595.rc769824826@nixpkgs.nixlore.dev>
In-Reply-To: <150595.rc769727517@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev> <150595.rc769727517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#discussion_r769824826
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qscintilla-qt4/default.nix b/pkgs/development/libraries/qscintilla-qt4/default.nix
> @@ -0,0 +1,70 @@
> +{ stdenv, lib, fetchurl, unzip
> +, qt4 ? null, qmake4Hook ? null
> +, withQt5 ? false, qtbase ? null, qtmacextras ? null, qmake ? null

I originally left this in to avoid breakage, but I think it's addressed by modifying all affected derivations still on Qt4.
