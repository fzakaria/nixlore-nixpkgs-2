From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liberfa: 1.7.1 -> 2.0.0
Date: Sun, 15 Aug 2021 02:30:41 +0000
Message-ID: <133888.c898985686@nixpkgs.nixlore.dev>
In-Reply-To: <133888@nixpkgs.nixlore.dev>
References: <133888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133888#issuecomment-898985686
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133888` at 3dfa3779 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- python38Packages.aplpy <https://gist.github.com/f9d68a36514dec9c6b6a6a299f1ca1da>
- python38Packages.asdf <https://gist.github.com/92bd29a579e6a96e9faeea7ae75c60de>
- python38Packages.pyregion <https://gist.github.com/7a65a61976c294d258849a2303452d5a>
- python38Packages.pytest-astropy <https://gist.github.com/c2f68a1ef2c6efc474747b6f63bc6102>
- python38Packages.reproject <https://gist.github.com/d64f2c069cd6de79e3dc1fe091fab4f1>
- python38Packages.spectral-cube <https://gist.github.com/e5bbb0a97715086326d8f915a31d1941>
- python38Packages.sunpy <https://gist.github.com/f7d6adb2f93bf091404a8cf3ab274922>
- python39Packages.aplpy <https://gist.github.com/e3c13054fc4e5f6469a9147e67e7b8c8>
- python39Packages.asdf <https://gist.github.com/3983b34d216e9fcd4830ea60e37cf3b7>
- python39Packages.pyregion <https://gist.github.com/e7f320f49609b72fd5654433f26438e9>
- python39Packages.pytest-astropy <https://gist.github.com/43ecdc4e2491a942ed94b5144a1eef10>
- python39Packages.reproject <https://gist.github.com/7554d440a67c4523d3cd5054b67664db>
- python39Packages.spectral-cube <https://gist.github.com/91a727896f55f082709edc605ee46dab>
- python39Packages.sunpy <https://gist.github.com/ca11734775e288ce197329e897e6bce0>

  16 packages built successfully:

- python38Packages.astropy
- python38Packages.astropy-healpix
- python38Packages.astroquery
- python38Packages.drms
- python38Packages.pyavm
- python38Packages.pyerfa
- python38Packages.pytest-astropy-header
- python38Packages.radio_beam
- python39Packages.astropy
- python39Packages.astropy-healpix
- python39Packages.astroquery
- python39Packages.drms
- python39Packages.pyavm
- python39Packages.pyerfa
- python39Packages.pytest-astropy-header
- python39Packages.radio_beam

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133888` at 3dfa3779 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- python38Packages.aplpy <https://gist.github.com/7cf4be10eb12aeb63812c2472d4846d8>
- python38Packages.asdf <https://gist.github.com/8885b474f5312984010cb2040a0cce1c>
- python38Packages.pyregion <https://gist.github.com/a98d27e256d0621511f86cee4827a308>
- python38Packages.pytest-astropy <https://gist.github.com/b974b690641d0c7ec68fa8e7c5647a6a>
- python38Packages.reproject <https://gist.github.com/05b5f113aa7cec3e6ac5342c4948e64b>
- python38Packages.spectral-cube <https://gist.github.com/d90c2f375d8e89be9d2382c4ef3879fe>
- python38Packages.sunpy <https://gist.github.com/29900bb106755a24bf706867c43359db>
- python39Packages.aplpy <https://gist.github.com/03b3c1dda0a76adb5fd887663e347c7d>
- python39Packages.asdf <https://gist.github.com/6db539bd87cfdbe4fc3333c10d263a62>
- python39Packages.pyregion <https://gist.github.com/24b899d92fa83edaac2fa3d2e4721799>
- python39Packages.pytest-astropy <https://gist.github.com/10a9d52947b1486d4b7b16ec08322a65>
- python39Packages.reproject <https://gist.github.com/ab701a532826f154f360bd3a5c09bdaf>
- python39Packages.spectral-cube <https://gist.github.com/9b2eb6f2e48010874504c2b447c803b5>
- python39Packages.sunpy <https://gist.github.com/68563dbe96dd6d78a174028797fd3139>

  17 packages built successfully:

- liberfa
- python38Packages.astropy
- python38Packages.astropy-healpix
- python38Packages.astroquery
- python38Packages.drms
- python38Packages.pyavm
- python38Packages.pyerfa
- python38Packages.pytest-astropy-header
- python38Packages.radio_beam
- python39Packages.astropy
- python39Packages.astropy-healpix
- python39Packages.astroquery
- python39Packages.drms
- python39Packages.pyavm
- python39Packages.pyerfa
- python39Packages.pytest-astropy-header
- python39Packages.radio_beam

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

autoreconfHook is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/liberfa/default.nix:7:3:
```
  |
7 |   buildInputs = [ autoreconfHook ];
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
