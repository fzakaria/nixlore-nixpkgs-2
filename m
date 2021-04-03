From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.09] bind: add patches for multiple CVEs
Date: Sat, 03 Apr 2021 00:01:59 +0000
Message-ID: <118369.c812759721@nixpkgs.nixlore.dev>
In-Reply-To: <118369@nixpkgs.nixlore.dev>
References: <118369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118369#issuecomment-812759721
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118369` at f3631d94 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- bind
- dnsutils

  20 packages built successfully:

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
- dnsperf
- dwm-status
- host
- inxi
- monitoring-plugins
- python27Packages.xapp
- python37Packages.xapp
- python38Packages.xapp
- sssd
- twa

  6 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/dns/bind/default.nix:40:5:
```
   |
40 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/dns/bind/default.nix:24:5:
```
   |
24 |     ./remove-mkdir-var.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/dns/bind/default.nix:35:5:
```
   |
35 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/dns/bind/default.nix:30:5:
```
   |
30 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/dns/bind/default.nix:25:5:
```
   |
25 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/dns/bind/default.nix:23:5:
```
   |
23 |     ./dont-keep-configure-flags.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 118369` at f3631d94 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- bind
- dnsutils

  25 packages built successfully:

- acme-sh
- autofs5
- bashSnippets
- blueberry
- check-wmiplus
- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.cjs
- cinnamon.nemo
- cinnamon.warpinator
- cinnamon.xapps
- dnsperf
- dwm-status
- host
- inxi
- monitoring-plugins
- nmapsi4
- python27Packages.xapp
- python37Packages.xapp
- python38Packages.xapp
- sssd
- testssl
- twa

  6 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/dns/bind/default.nix:25:5:
```
   |
25 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/dns/bind/default.nix:40:5:
```
   |
40 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/dns/bind/default.nix:24:5:
```
   |
24 |     ./remove-mkdir-var.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/dns/bind/default.nix:23:5:
```
   |
23 |     ./dont-keep-configure-flags.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/dns/bind/default.nix:35:5:
```
   |
35 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/dns/bind/default.nix:30:5:
```
   |
30 |     (fetchpatch {
   |     ^
```
