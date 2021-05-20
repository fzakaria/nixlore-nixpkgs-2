From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.16.15 -> 9.16.16
Date: Thu, 20 May 2021 12:17:18 +0000
Message-ID: <123790.c845049099@nixpkgs.nixlore.dev>
In-Reply-To: <123790@nixpkgs.nixlore.dev>
References: <123790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123790#issuecomment-845049099
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123790` at d0335f16 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- bind
- dig (dnsutils)

  21 packages built successfully:

- autofs5
- bashSnippets
- blueberry
- cinnamon.cinnamon-common
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.cjs
- cinnamon.nemo
- cinnamon.warpinator
- cinnamon.xapps
- cinnamon.xviewer
- dwm-status
- host
- inxi
- monitoring-plugins
- python38Packages.xapp
- python39Packages.xapp
- sssd
- twa
- xed-editor
- xplayer

  3 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/dns/bind/default.nix:1:34:
```
  |
1 | { config, stdenv, lib, fetchurl, fetchpatch
  |                                  ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/dns/bind/default.nix:23:5:
```
   |
23 |     ./dont-keep-configure-flags.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/dns/bind/default.nix:24:5:
```
   |
24 |     ./remove-mkdir-var.patch
   |     ^
```
