From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Wed, 05 Jan 2022 23:02:14 +0000
Message-ID: <150595.rc779194433@nixpkgs.nixlore.dev>
In-Reply-To: <150595.patch.8dfa51682458@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev> <150595.patch.8dfa51682458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#discussion_r779194433
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qscintilla-qt4/default.nix b/pkgs/development/libraries/qscintilla-qt4/default.nix
> @@ -0,0 +1,63 @@
> +{ stdenv, lib, fetchurl, unzip, qt4, qmake4Hook
> +}:
> +
> +let
> +  pname = "qscintilla-qt4";
> +  version = "2.11.6";

Put this few lines below instead of `inherit pname version;` and you can drop the whole `let` block.
