From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.surepy: 0.5.0 -> 0.6.0
Date: Sat, 08 May 2021 03:47:59 +0000
Message-ID: <121732.c835058112@nixpkgs.nixlore.dev>
In-Reply-To: <121732@nixpkgs.nixlore.dev>
References: <121732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121732#issuecomment-835058112
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121732` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  32 packages marked as broken and skipped:

- evillimiter
- jellyfin-mpv-shim
- python38Packages.baselines
- python38Packages.ignite
- python38Packages.labelbox
- python38Packages.ndjson
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.pyro-ppl
- python38Packages.pytorch-lightning
- python38Packages.pytorch-metric-learning
- python38Packages.pywick
- python38Packages.rising
- python38Packages.scancode-toolkit
- python38Packages.shap
- python38Packages.skorch
- python38Packages.textacy
- python38Packages.toggl-cli
- python39Packages.baselines
- python39Packages.ignite
- python39Packages.labelbox
- python39Packages.ndjson
- python39Packages.optuna
- python39Packages.pyro-ppl
- python39Packages.pytorch-lightning
- python39Packages.pytorch-metric-learning
- python39Packages.pywick
- python39Packages.rising
- python39Packages.scancode-toolkit
- python39Packages.skorch
- python39Packages.textacy
- tts

  28 packages failed to build:

- apache-airflow
- backblaze-b2
- keepkey_agent (python38Packages.keepkey_agent)
- ledger_agent (python38Packages.ledger_agent)
- magic-wormhole (python38Packages.magic-wormhole)
- manim
- mnemosyne
- nrfutil
- python38Packages.datashader
- python38Packages.intake
- python38Packages.mesa
- python38Packages.parfive
- python38Packages.pypiserver
- python38Packages.salmon-mail
- python38Packages.spacy
- python38Packages.sunpy
- trezor_agent (python38Packages.trezor_agent)
- python39Packages.intake
- python39Packages.keepkey_agent
- python39Packages.ledger_agent
- python39Packages.magic-wormhole
- python39Packages.mesa
- python39Packages.parfive
- python39Packages.pypiserver
- python39Packages.salmon-mail
- python39Packages.spacy
- python39Packages.sunpy
- python39Packages.trezor_agent

  133 packages built:

- aiodnsbrute
- ansible-lint (python38Packages.ansible-lint)
- checkov
- conan
- dpt-rp1-py
- duplicity
- duply
- ffmpeg-normalize
- gdown (python38Packages.gdown)
- kaggle (python38Packages.kaggle)
- ldeep
- lieer
- luigi
- mathlibtools (python38Packages.mathlibtools)
- noto-fonts-emoji
- papis (python38Packages.papis)
- past-time
- piston-cli
- plex-mpv-shim
- python38Packages.afdko
- python38Packages.aiosmb
- python38Packages.ansible-kernel
- python38Packages.ansible-runner
- python38Packages.b2sdk
- python38Packages.cirq
- python38Packages.cve-bin-tool
- python38Packages.datasets
- python38Packages.dipy
- python38Packages.dnachisel
- python38Packages.enrich
- python38Packages.ffmpeg-progress-yield
- python38Packages.genome-collector
- python38Packages.gradient
- python38Packages.gradient-utils
- python38Packages.graphtage
- python38Packages.gtts
- python38Packages.habanero
- python38Packages.holoviews
- python38Packages.huggingface-hub
- python38Packages.hvplot
- python38Packages.hyperopt
- python38Packages.internetarchive
- python38Packages.libagent
- python38Packages.lsassy
- python38Packages.moviepy
- python38Packages.msldap
- python38Packages.myfitnesspal
- python38Packages.nagiosplugin
- python38Packages.nbsmoke
- python38Packages.nltk
- python38Packages.nototools
- python38Packages.panel
- python38Packages.papermill
- python38Packages.perfplot
- python38Packages.plexapi
- python38Packages.proglog
- python38Packages.pyppeteer
- python38Packages.pypykatz
- python38Packages.python-daemon
- python38Packages.python-miio
- python38Packages.python-mpv-jsonipc
- python38Packages.rbtools
- python38Packages.rich
- python38Packages.sacremoses
- python38Packages.surepy
- python38Packages.thinc
- python38Packages.tqdm
- python38Packages.transformers
- python38Packages.tubeup
- python38Packages.twine
- python39Packages.afdko
- python39Packages.aiosmb
- python39Packages.ansible-kernel
- python39Packages.ansible-lint
- python39Packages.ansible-runner
- python39Packages.b2sdk
- python39Packages.cirq
- python39Packages.cve-bin-tool
- python39Packages.datasets
- python39Packages.dipy
- python39Packages.dnachisel
- python39Packages.enrich
- python39Packages.ffmpeg-progress-yield
- python39Packages.gdown
- python39Packages.genome-collector
- python39Packages.gradient
- python39Packages.gradient-utils
- python39Packages.graphtage
- python39Packages.gtts
- python39Packages.habanero
- python39Packages.holoviews
- python39Packages.huggingface-hub
- python39Packages.hvplot
- python39Packages.hyperopt
- python39Packages.internetarchive
- python39Packages.kaggle
- python39Packages.libagent
- python39Packages.lsassy
- python39Packages.mathlibtools
- python39Packages.moviepy
- python39Packages.msldap
- python39Packages.myfitnesspal
- python39Packages.nagiosplugin
- python39Packages.nbsmoke
- python39Packages.nltk
- python39Packages.nototools
- python39Packages.panel
- python39Packages.papermill
- python39Packages.papis
- python39Packages.perfplot
- python39Packages.plexapi
- python39Packages.proglog
- python39Packages.pyppeteer
- python39Packages.pypykatz
- python39Packages.python-daemon
- python39Packages.python-miio
- python39Packages.python-mpv-jsonipc
- python39Packages.rbtools
- python39Packages.rich
- python39Packages.sacremoses
- python39Packages.surepy
- python39Packages.thinc
- python39Packages.tqdm
- python39Packages.transformers
- python39Packages.tubeup
- python39Packages.twine
- r128gain
- sacad
- spotdl
- theharvester
- tinyprog
- tockloader
- urlwatch
