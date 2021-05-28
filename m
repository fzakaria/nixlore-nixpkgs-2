From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.emoji-selector: 19 -> 20
Date: Fri, 28 May 2021 16:42:24 +0000
Message-ID: <124773.c850540812@nixpkgs.nixlore.dev>
In-Reply-To: <124773@nixpkgs.nixlore.dev>
References: <124773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124773#issuecomment-850540812
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124773` at 2ed04ad7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnomeExtensions.emoji-selector

  1 suggestion:

- warning: unused-argument

Unused argument: `gettext`.
Near pkgs/desktops/gnome/extensions/emoji-selector/default.nix:1:39:
```
  |
1 | { lib, stdenv, fetchFromGitHub, glib, gettext }:
  |                                       ^
```
