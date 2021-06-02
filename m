From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyopengl: use secure pillow
Date: Wed, 02 Jun 2021 10:44:16 +0000
Message-ID: <125352.c852922061@nixpkgs.nixlore.dev>
In-Reply-To: <125352@nixpkgs.nixlore.dev>
References: <125352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125352#issuecomment-852922061
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125352` at d072f0a8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- grass
- impressive
- metamorphose2

  5 packages failed to build:

- cq-editor <https://gist.github.com/d0dd95d376292cda59cf5b73ae6cf98c>
- python39Packages.binwalk-full <https://gist.github.com/4475a1c41c15849eba60023538366586>
- python39Packages.enamlx <https://gist.github.com/abded41ae6eb42784e27263ffdf5753c>
- python39Packages.pyqtgraph <https://gist.github.com/c6aa4a7343c47034e42918c1b7ab0925>
- python39Packages.spyder_3 <https://gist.github.com/3e458478083fcecadf69184ce58b323e>

  9 packages skipped due to time constraints:

- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- python39Packages.rl-coach

  7 packages built successfully:

- cura_stable
- displaycal
- loxodo
- plover.stable
- python39Packages.pyopengl
- torchat
- winpdb

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125352` at d072f0a8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- grass
- impressive
- metamorphose2

  5 packages failed to build:

- cq-editor <https://gist.github.com/6a86061d7b78c9217276518229beae89>
- python39Packages.binwalk-full <https://gist.github.com/724c5d23a9d252313f0b7ae6ca2ba6d2>
- python39Packages.enamlx <https://gist.github.com/ecd0f453ba3d91f46c4b40f2e2beb85d>
- python39Packages.pyqtgraph <https://gist.github.com/bec9da608bd0088ccaa03b21a5a887e9>
- python39Packages.spyder_3 <https://gist.github.com/eda894930815afee417a9a068d6b6196>

  9 packages skipped due to time constraints:

- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- python39Packages.rl-coach

  9 packages built successfully:

- curaByDagoma
- cura_stable
- displaycal
- loxodo
- plover.stable
- python39Packages.pyopengl
- scyther
- torchat
- winpdb

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
