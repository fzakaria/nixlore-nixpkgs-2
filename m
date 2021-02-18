From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bind: 9.16.11 -> 9.16.12
Date: Thu, 18 Feb 2021 21:11:50 +0000
Message-ID: <113645.c781637476@nixpkgs.nixlore.dev>
In-Reply-To: <113645@nixpkgs.nixlore.dev>
References: <113645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113645#issuecomment-781637476
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113645` at 9aaafac2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- dwm-status <https://gist.github.com/c56d908f5624372a04b16a09bd9d3d66>

  21 packages built:

- autofs5 <https://gist.github.com/e1f4f645d2887269e4aaa674eadb0338>
- bashSnippets <https://gist.github.com/57520088733ef247f606e96670d06e24>
- bind <https://gist.github.com/ef7e95d0c5f73bf4e50522b865b09fee>
- blueberry <https://gist.github.com/23cc3272a9a54265f64154bd76a79b13>
- cinnamon.cinnamon-common <https://gist.github.com/8de6d305a2f41c742aefcaf418d420ff>
- cinnamon.cinnamon-screensaver <https://gist.github.com/c0c06509067aa7a0f00a98261ea63149>
- cinnamon.cinnamon-session <https://gist.github.com/a8f1cf515c61f09ef04d523098278889>
- cinnamon.cjs <https://gist.github.com/b21cca2c4f4a96cc67077a761e558583>
- cinnamon.nemo <https://gist.github.com/64cc0f539eda118a851e25f06b00535a>
- cinnamon.warpinator <https://gist.github.com/14f1db2970bb85758cb812db8b6e833c>
- cinnamon.xapps <https://gist.github.com/e6e4e62468ff28ed9fbf512ab17f1822>
- cinnamon.xviewer <https://gist.github.com/1efc231300e0bfbdf0d8a53c6422b2b7>
- dnsutils <https://gist.github.com/70713cfa4c15fb3664c77c9d39054b23>
- host <https://gist.github.com/28de763fbcc2dccd356f889795bb4588>
- inxi <https://gist.github.com/a58760c5d618b5d38c8bd1e8765a4f2a>
- monitoring-plugins <https://gist.github.com/f4241dc955687598b4d02cdae99e3183>
- python37Packages.xapp <https://gist.github.com/b4cbaf145ade8ed8c432dc4a793fff46>
- python38Packages.xapp <https://gist.github.com/9951f42c21608649ae5ba4bda6c973cd>
- python39Packages.xapp <https://gist.github.com/6881224fe9f2314e292f9ec63db06b8a>
- sssd <https://gist.github.com/48fccece755ff6d29445b48359719f0b>
- twa <https://gist.github.com/c12e8c115a749395967cd45546d6e9b8>

  3 suggestions:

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
Near pkgs/servers/dns/bind/default.nix:24:5:
```
   |
24 |     ./remove-mkdir-var.patch
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/dns/bind/default.nix:1:34:
```
  |
1 | { config, stdenv, lib, fetchurl, fetchpatch
  |                                  ^
```
