From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pydantic: fix build on darwin
Date: Sat, 16 Jul 2022 16:46:32 +0000
Message-ID: <181743.c1186236510@nixpkgs.nixlore.dev>
In-Reply-To: <181743@nixpkgs.nixlore.dev>
References: <181743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181743#issuecomment-1186236510
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 181743` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- cfripper
- dyndnsc
- napari
- python310Packages.json-logging
- python310Packages.napari
- python310Packages.napari-npe2
- python310Packages.pymatgen-lammps
- python310Packages.qcelemental
- python310Packages.qcengine
- python39Packages.dalle-mini
- python39Packages.json-logging
- python39Packages.napari
- python39Packages.napari-npe2
- python39Packages.pymatgen-lammps
- python39Packages.qcelemental
- python39Packages.qcengine

  22 packages failed to build:

- python310Packages.bsblan
- python310Packages.elgato
- python310Packages.gcal-sync
- python310Packages.ibis-framework
- python310Packages.open-meteo
- python310Packages.pvo
- rstcheck (python310Packages.rstcheck)
- python310Packages.rstcheck-core
- python310Packages.tailscale
- python310Packages.vehicle
- python310Packages.xbox-webapi
- python39Packages.bsblan
- python39Packages.elgato
- python39Packages.gcal-sync
- python39Packages.ibis-framework
- python39Packages.open-meteo
- python39Packages.pvo
- python39Packages.rstcheck
- python39Packages.rstcheck-core
- python39Packages.tailscale
- python39Packages.vehicle
- python39Packages.xbox-webapi

  81 packages built:

- cloudflare-dyndns
- cmake-language-server
- etebase-server (python310Packages.etebase-server)
- nimbo
- openai (python310Packages.openai)
- python310Packages.castepxbin
- python310Packages.cirq
- python310Packages.cirq-rigetti
- python310Packages.dependency-injector
- python310Packages.fastapi
- python310Packages.fastapi-mail
- python310Packages.huum
- python310Packages.hypothesis-auto
- python310Packages.intellifire4py
- python310Packages.jedi-language-server
- python310Packages.monty
- python310Packages.ormar
- python310Packages.peco
- python310Packages.pyaussiebb
- python310Packages.pycfmodel
- python310Packages.pydantic
- python310Packages.pygls
- python310Packages.pymatgen
- python310Packages.pyquil
- python310Packages.python-kasa
- python310Packages.pyunifiprotect
- python310Packages.qcs-api-client
- python310Packages.radios
- python310Packages.slowapi
- python310Packages.spacy
- python310Packages.spacy-loggers
- python310Packages.spacy-transformers
- python310Packages.sumo
- python310Packages.textacy
- python310Packages.thinc
- python310Packages.typical
- python310Packages.wandb
- python310Packages.webauthn
- python310Packages.yolink-api
- python310Packages.zwave-js-server-python
- python39Packages.atomman
- python39Packages.castepxbin
- python39Packages.cirq
- python39Packages.cirq-rigetti
- python39Packages.cloudflare-dyndns
- python39Packages.dependency-injector
- python39Packages.etebase-server
- python39Packages.fastapi
- python39Packages.fastapi-mail
- python39Packages.huum
- python39Packages.hypothesis-auto
- python39Packages.intellifire4py
- python39Packages.jedi-language-server
- python39Packages.monty
- python39Packages.openai
- python39Packages.ormar
- python39Packages.peco
- python39Packages.pyaussiebb
- python39Packages.pycfmodel
- python39Packages.pydantic
- python39Packages.pygls
- python39Packages.pymatgen
- python39Packages.pyquil
- python39Packages.python-kasa
- python39Packages.pyunifiprotect
- python39Packages.qcs-api-client
- python39Packages.radios
- python39Packages.slowapi
- python39Packages.spacy
- python39Packages.spacy-loggers
- python39Packages.spacy-transformers
- python39Packages.sumo
- python39Packages.textacy
- python39Packages.thinc
- python39Packages.wandb
- python39Packages.webauthn
- python39Packages.yolink-api
- python39Packages.zwave-js-server-python
- soco-cli
- stacs
- theharvester

_Before this fix, none of these packages built on darwin_
