From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qwt: 6.1.6 -> 6.2.0
Date: Tue, 14 Sep 2021 13:53:30 +0000
Message-ID: <137804.c919173567@nixpkgs.nixlore.dev>
In-Reply-To: <137804@nixpkgs.nixlore.dev>
References: <137804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137804#issuecomment-919173567
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137804` at d3ed6d63 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- sonic-pi

  6 packages failed to build:

- caneda <https://gist.github.com/bd33103c10a3e61d91503f9b8efb4ba1>
- gnuradio <https://gist.github.com/d38876c8314bd4b506142fb7d51a62e4>
- gnuradioPackages.gnuradio <https://gist.github.com/84ba54408bec97c464297d026130eee6>
- linssid <https://gist.github.com/420f2a7d3e2e9a861671b7220b28a197>
- opl3bankeditor <https://gist.github.com/c25a50b170d8947dfbd5c512134b7822>
- opn2bankeditor <https://gist.github.com/71e854b1124b549f6b1b4e72d1ceb707>

  11 packages skipped due to time constraints:

- gnss-sdr
- gnuradio3_8
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.gnuradio
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- gnuradio3_8Packages.rds
- pothos
- qgis
- qgis-unwrapped
- ...

  5 packages built successfully:

- libsForQt5.qwt (libsForQt515.qwt ,plasma5Packages.qwt)
- libsForQt512.qwt
- libsForQt514.qwt
- qstopmotion
- testdisk-qt

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`qmakeFlags` cannot contain spaces, please use `qmakeFlagsArray` in Bash.

Near pkgs/development/libraries/qwt/6.nix:18:3:
```
   |
18 |   qmakeFlags = [ "-after doc.path=$out/share/doc/${name}" ];
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137804` at d3ed6d63 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- caneda <https://gist.github.com/b6b130ed24b5010cbacc8be9f9a601c3>
- gnuradio <https://gist.github.com/df5d269ea4b71c9300315da238ef3eab>
- gnuradioPackages.gnuradio <https://gist.github.com/901289040fc4dbcceaa2bdffc83858cc>
- linssid <https://gist.github.com/0317b8684a3bfaf5ab6901f0eae22f7a>
- opl3bankeditor <https://gist.github.com/5c48c1d53ae6c1eb0e7f0546e1e4b32d>
- opn2bankeditor <https://gist.github.com/023e594b9fef3041e2c6a556d91330c4>

  11 packages skipped due to time constraints:

- gnss-sdr
- gnuradio3_8
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.gnuradio
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- gnuradio3_8Packages.rds
- pothos
- qgis
- qgis-unwrapped
- ...

  6 packages built successfully:

- libsForQt5.qwt (libsForQt515.qwt ,plasma5Packages.qwt)
- libsForQt512.qwt
- libsForQt514.qwt
- qstopmotion
- sonic-pi
- testdisk-qt

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`qmakeFlags` cannot contain spaces, please use `qmakeFlagsArray` in Bash.

Near pkgs/development/libraries/qwt/6.nix:18:3:
```
   |
18 |   qmakeFlags = [ "-after doc.path=$out/share/doc/${name}" ];
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
