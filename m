From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tqdm: 4.58.0 -> 4.60.0
Date: Fri, 16 Apr 2021 17:14:09 +0000
Message-ID: <119623.c821319218@nixpkgs.nixlore.dev>
In-Reply-To: <119623@nixpkgs.nixlore.dev>
References: <119623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119623#issuecomment-821319218
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 119623` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

8 packages marked as broken and skipped:

- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.shap
- python38Packages.skorch
- python38Packages.textacy
- python39Packages.optuna
- python39Packages.skorch
- python39Packages.textacy

  3 packages failed to build and already failed to build on hydra master:

- apache-airflow: log was empty
- python38Packages.pywick: log was empty
- python39Packages.pywick: log was empty

  2 packages failed to build and are new build failures:

- python38Packages.pytorch-metric-learning: log was empty
- python39Packages.pytorch-metric-learning: log was empty

166 packages built:

- aiodnsbrute
- backblaze-b2
- check_systemd
- checkov
- conan
- deja-dup
- dpt-rp1-py
- duplicity
- duply
- evdevremapkeys
- evillimiter
- ffmpeg-normalize
- gdown (python38Packages.gdown)
- gnome-keysign
- home-assistant
- jellyfin-mpv-shim
- kaggle (python38Packages.kaggle)
- keepkey_agent (python38Packages.keepkey_agent)
- ldeep
- ledger_agent (python38Packages.ledger_agent)
- lieer
- luigi
- magic-wormhole (python38Packages.magic-wormhole)
- manim
- mathlibtools (python38Packages.mathlibtools)
- mnemosyne
- noto-fonts-emoji
- nrfutil
- ocrmypdf
- papis (python38Packages.papis)
- past-time
- plex-mpv-shim
- python38Packages.afdko
- python38Packages.aiosmb
- python38Packages.ansible-kernel
- python38Packages.ansible-runner
- python38Packages.b2sdk
- python38Packages.baselines
- python38Packages.cirq
- python38Packages.datasets
- python38Packages.datashader
- python38Packages.dipy
- python38Packages.dnachisel
- python38Packages.genome-collector
- python38Packages.gradient
- python38Packages.gradient-utils
- python38Packages.graphtage
- python38Packages.gtts
- python38Packages.holoviews
- python38Packages.huggingface-hub
- python38Packages.hvplot
- python38Packages.hyperopt
- python38Packages.ignite
- python38Packages.intake
- python38Packages.internetarchive
- python38Packages.labelbox
- python38Packages.libagent
- python38Packages.lsassy
- python38Packages.mesa
- python38Packages.moviepy
- python38Packages.msldap
- python38Packages.nagiosplugin
- python38Packages.nbsmoke
- python38Packages.ndjson
- python38Packages.nltk
- python38Packages.nototools
- python38Packages.panel
- python38Packages.papermill
- python38Packages.parfive
- python38Packages.perfplot
- python38Packages.plexapi
- python38Packages.proglog
- python38Packages.pyppeteer
- python38Packages.pypykatz
- python38Packages.pyro-ppl
- python38Packages.python-daemon
- python38Packages.python-miio
- python38Packages.python-mpv-jsonipc
- python38Packages.pytorch-lightning
- python38Packages.rbtools
- python38Packages.rising
- python38Packages.sacremoses
- python38Packages.salmon-mail
- python38Packages.spacy
- python38Packages.sunpy
- python38Packages.thinc
- python38Packages.toggl-cli
- python38Packages.tqdm
- python38Packages.transformers
- trezor_agent (python38Packages.trezor_agent)
- python38Packages.tubeup
- python38Packages.twine
- python39Packages.afdko
- python39Packages.aiosmb
- python39Packages.ansible-kernel
- python39Packages.ansible-runner
- python39Packages.b2sdk
- python39Packages.baselines
- python39Packages.cirq
- python39Packages.datasets
- python39Packages.dipy
- python39Packages.dnachisel
- python39Packages.gdown
- python39Packages.genome-collector
- python39Packages.gradient
- python39Packages.gradient-utils
- python39Packages.graphtage
- python39Packages.gtts
- python39Packages.holoviews
- python39Packages.huggingface-hub
- python39Packages.hvplot
- python39Packages.hyperopt
- python39Packages.ignite
- python39Packages.intake
- python39Packages.internetarchive
- python39Packages.kaggle
- python39Packages.keepkey_agent
- python39Packages.labelbox
- python39Packages.ledger_agent
- python39Packages.libagent
- python39Packages.lsassy
- python39Packages.magic-wormhole
- python39Packages.mathlibtools
- python39Packages.mesa
- python39Packages.moviepy
- python39Packages.msldap
- python39Packages.nagiosplugin
- python39Packages.nbsmoke
- python39Packages.ndjson
- python39Packages.nltk
- python39Packages.nototools
- python39Packages.panel
- python39Packages.papermill
- python39Packages.papis
- python39Packages.parfive
- python39Packages.perfplot
- python39Packages.plexapi
- python39Packages.proglog
- python39Packages.pyppeteer
- python39Packages.pypykatz
- python39Packages.pyro-ppl
- python39Packages.python-daemon
- python39Packages.python-miio
- python39Packages.python-mpv-jsonipc
- python39Packages.pytorch-lightning
- python39Packages.rbtools
- python39Packages.rising
- python39Packages.sacremoses
- python39Packages.salmon-mail
- python39Packages.spacy
- python39Packages.sunpy
- python39Packages.thinc
- python39Packages.tqdm
- python39Packages.transformers
- python39Packages.trezor_agent
- python39Packages.tubeup
- python39Packages.twine
- r128gain
- sacad
- spotdl
- tartube
- theharvester
- tinyprog
- tts
- twitter-color-emoji
- urlwatch
