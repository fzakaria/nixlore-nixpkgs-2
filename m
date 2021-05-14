From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.caffeine: 37 -> 38
Date: Fri, 14 May 2021 00:50:20 +0000
Message-ID: <122923.c840920940@nixpkgs.nixlore.dev>
In-Reply-To: <122923@nixpkgs.nixlore.dev>
References: <122923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122923#issuecomment-840920940
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122923` at f3e6d6ba run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnomeExtensions.caffeine

  2 suggestions:

- warning: unused-argument

Unused argument: `gnome`.
Near pkgs/desktops/gnome/extensions/caffeine/default.nix:1:54:
```
  |
1 | { lib, stdenv, fetchFromGitHub, glib, gettext, bash, gnome }:
  |                                                      ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome/extensions/caffeine/default.nix:36:5:
```
   |
36 |     license = licenses.gpl2;
   |     ^
```
