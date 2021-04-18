From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpir: Add --enable-fat build option
Date: Sun, 18 Apr 2021 13:08:29 +0000
Message-ID: <119791.c821989249@nixpkgs.nixlore.dev>
In-Reply-To: <119791@nixpkgs.nixlore.dev>
References: <119791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119791#issuecomment-821989249
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119791` at a2760598 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- libsForQt512.alkimia
- polymake

  16 packages skipped due to time constraints:

- arb
- gfan
- gnss-sdr
- gnuradio
- gnuradio3_7Minimal
- gnuradio3_8
- gnuradio3_8Minimal
- gnuradio3_8Packages.gnuradio
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- ...

  10 packages built successfully:

- flint
- kmymoney
- libsForQt5.alkimia (libsForQt515.alkimia ,plasma5Packages.alkimia)
- libsForQt514.alkimia
- mpir
- pynac
- python38Packages.symengine
- python39Packages.symengine
- singular
- symengine

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`configureFlags` cannot contain spaces, please use `configureFlagsArray` in Bash.

Near pkgs/development/libraries/mpir/default.nix:14:3:
```
   |
14 |   configureFlags = [ "--enable-cxx --enable-fat" ];
   |   ^
```
--------

Result of `nixpkgs-review pr 119791` at a2760598 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- libsForQt512.alkimia

  19 packages skipped due to time constraints:

- arb
- gfan
- gnss-sdr
- gnuradio
- gnuradio3_7Minimal
- gnuradio3_8
- gnuradio3_8Minimal
- gnuradio3_8Packages.gnuradio
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- ...

  10 packages built successfully:

- flint
- kmymoney
- libsForQt5.alkimia (libsForQt515.alkimia ,plasma5Packages.alkimia)
- libsForQt514.alkimia
- mpir
- pynac
- python38Packages.symengine
- python39Packages.symengine
- singular
- symengine

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`configureFlags` cannot contain spaces, please use `configureFlagsArray` in Bash.

Near pkgs/development/libraries/mpir/default.nix:14:3:
```
   |
14 |   configureFlags = [ "--enable-cxx --enable-fat" ];
   |   ^
```
