From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.async-upnp-client: 0.16.0 -> 0.16.1; python3Packages.clldutils: 3.7.0 -> 3.8.0; + deepmerge, sacn
Date: Fri, 23 Apr 2021 00:45:07 +0000
Message-ID: <120280.c825304796@nixpkgs.nixlore.dev>
In-Reply-To: <120280@nixpkgs.nixlore.dev>
References: <120280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120280#issuecomment-825304796
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120280` at 8403f1b6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- python38Packages.anyio <https://gist.github.com/da7b04eb064b04100e446516096e8dd6>
- python38Packages.ircrobots <https://gist.github.com/8f799e982d157b6c1195e02b5f303f2b>
- python38Packages.jupyter_server <https://gist.github.com/547b05da646546a947e1a8d7420556be>
- python38Packages.jupyterlab <https://gist.github.com/6738068c249aff586b4026e1ab070910>
- python38Packages.jupyterlab_server <https://gist.github.com/e0a3b40a5834f7bfa925e0eb43e8f89a>
- python38Packages.nbclassic <https://gist.github.com/42157859d2cd48226c649ad8705139ee>
- python39Packages.anyio <https://gist.github.com/73e9cfe1b6f0b54b9db362012846e2b6>
- python39Packages.ircrobots <https://gist.github.com/bc2738bbcd2e6715f9f08e1411fa65f6>
- python39Packages.jupyter_server <https://gist.github.com/adb81393493e5a3d6acbb2cad2850966>
- python39Packages.jupyterlab <https://gist.github.com/3b4ba6d610f4c544ae8693008d271b8e>
- python39Packages.jupyterlab_server <https://gist.github.com/11ec4d5718497abda548bad9cca3c990>
- python39Packages.nbclassic <https://gist.github.com/d9c335cbe298a4ee73a609ab5ed82038>

  1 package skipped due to time constraints:

- tts

  11 packages built successfully:

- home-assistant
- python38Packages.async-upnp-client
- python38Packages.clldutils
- python38Packages.openhomedevice
- python38Packages.phonemizer
- python38Packages.segments
- python39Packages.async-upnp-client
- python39Packages.clldutils
- python39Packages.openhomedevice
- python39Packages.phonemizer
- python39Packages.segments

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
