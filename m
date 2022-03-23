From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk 3 wxGTX 3.1 programs POEdit, Kicad, and QGIS fail assertion '(withWebKit -> (stdenv).isDarwin)'
Date: Wed, 23 Mar 2022 21:13:00 +0000
Message-ID: <165444.c1076825859@nixpkgs.nixlore.dev>
In-Reply-To: <165444@nixpkgs.nixlore.dev>
References: <165444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165444#issuecomment-1076825859
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also affecting `qgis` on linux:

```
$ nix-build $NIXPKGS -A qgis
error: assertion '(withWebKit -> (stdenv).isDarwin)' failed

       at /home/wcohen/programming/nix/nixpkgs/pkgs/development/libraries/wxwidgets/wxGTK31.nix:35:1:

           34|
           35| assert withWebKit -> stdenv.isDarwin;
             | ^
           36|
(use '--show-trace' to show detailed location information)
```
