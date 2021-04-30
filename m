From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rich: make `ipywidgets` dependency optional
Date: Fri, 30 Apr 2021 09:36:19 +0000
Message-ID: <121243.c829971892@nixpkgs.nixlore.dev>
In-Reply-To: <121243@nixpkgs.nixlore.dev>
References: <121243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121243#issuecomment-829971892
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121243` at 32d77de2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- python38Packages.datashader
- python38Packages.ignite
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.shap
- python38Packages.skorch
- python38Packages.spacy
- python38Packages.textacy
- python38Packages.thinc
- python39Packages.ignite
- ...

  4 packages failed to build:

- nrfutil <https://gist.github.com/15f8705720428d11d3a3bab349423836>
- python38Packages.cirq <https://gist.github.com/874af45b9ef375461224c768443f6ada>
- python39Packages.cirq <https://gist.github.com/d4b4ea290a96a4d5d50bf21154fa50cc>
- tockloader <https://gist.github.com/c74f7ee266e8dfd44bf2d887a8555e04>

  82 packages skipped due to time constraints:

- apache-airflow
- backblaze-b2
- check_systemd
- conan
- deja-dup
- duplicity
- duply
- evdevremapkeys
- ffmpeg-normalize
- gnome-keysign
- ...

  97 packages built successfully:

- aiodnsbrute
- ansible-lint (python38Packages.ansible-lint)
- checkov
- dpt-rp1-py
- evillimiter
- gdown (python38Packages.gdown)
- kaggle (python38Packages.kaggle)
- ldeep
- lieer
- magic-wormhole (python38Packages.magic-wormhole)
- mathlibtools (python38Packages.mathlibtools)
- papis (python38Packages.papis)
- past-time
- piston-cli
- python38Packages.afdko
- python38Packages.aiosmb
- python38Packages.ansible-kernel
- python38Packages.ansible-runner
- python38Packages.b2sdk
- python38Packages.cve-bin-tool
- python38Packages.datasets
- python38Packages.enrich
- python38Packages.ffmpeg-progress-yield
- python38Packages.graphtage
- python38Packages.habanero
- python38Packages.huggingface-hub
- python38Packages.hyperopt
- python38Packages.internetarchive
- python38Packages.mesa
- python38Packages.moviepy
- python38Packages.msldap
- python38Packages.myfitnesspal
- python38Packages.nltk
- python38Packages.nototools
- python38Packages.panel
- python38Packages.papermill
- python38Packages.parfive
- python38Packages.perfplot
- python38Packages.plexapi
- python38Packages.proglog
- python38Packages.pyppeteer
- python38Packages.python-daemon
- python38Packages.python-miio
- python38Packages.python-mpv-jsonipc
- python38Packages.rbtools
- python38Packages.rich
- python38Packages.sacremoses
- python38Packages.surepy
- python38Packages.tqdm
- python38Packages.transformers
- python38Packages.twine
- python39Packages.afdko
- python39Packages.aiosmb
- python39Packages.ansible-kernel
- python39Packages.ansible-lint
- python39Packages.ansible-runner
- python39Packages.b2sdk
- python39Packages.cve-bin-tool
- python39Packages.datasets
- python39Packages.enrich
- python39Packages.ffmpeg-progress-yield
- python39Packages.gdown
- python39Packages.graphtage
- python39Packages.habanero
- python39Packages.huggingface-hub
- python39Packages.hyperopt
- python39Packages.internetarchive
- python39Packages.kaggle
- python39Packages.magic-wormhole
- python39Packages.mathlibtools
- python39Packages.mesa
- python39Packages.moviepy
- python39Packages.msldap
- python39Packages.myfitnesspal
- python39Packages.nltk
- python39Packages.panel
- python39Packages.papermill
- python39Packages.papis
- python39Packages.parfive
- python39Packages.perfplot
- python39Packages.plexapi
- python39Packages.proglog
- python39Packages.pyppeteer
- python39Packages.python-daemon
- python39Packages.python-miio
- python39Packages.python-mpv-jsonipc
- python39Packages.rbtools
- python39Packages.rich
- python39Packages.sacremoses
- python39Packages.surepy
- python39Packages.tqdm
- python39Packages.transformers
- python39Packages.twine
- r128gain
- sacad
- spotdl
- tinyprog

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
