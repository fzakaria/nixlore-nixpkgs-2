From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {box2d,liblangtag}: enable on darwin
Date: Sat, 12 Jun 2021 05:06:18 +0000
Message-ID: <126643.c860000034@nixpkgs.nixlore.dev>
In-Reply-To: <126643@nixpkgs.nixlore.dev>
References: <126643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126643#issuecomment-860000034
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126643` at 586c254c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- odpdown

  6 packages skipped due to time constraints:

- libreoffice (libreoffice-still)
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- unoconv

  3 packages built successfully:

- glabels
- libe-book
- liblangtag

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchFromBitbucket`.
Near pkgs/development/libraries/liblangtag/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, fetchFromBitbucket, autoreconfHook, gtk-doc, gettext
  |                          ^
```
--------

Result of `nixpkgs-review pr 126643` at 9840e757 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- odpdown

  6 packages skipped due to time constraints:

- libreoffice (libreoffice-still)
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- unoconv

  3 packages built successfully:

- glabels
- libe-book
- liblangtag
