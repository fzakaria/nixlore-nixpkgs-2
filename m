From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic: cythonize
Date: Thu, 17 Feb 2022 19:03:23 +0000
Message-ID: <160456.c1043310635@nixpkgs.nixlore.dev>
In-Reply-To: <160456@nixpkgs.nixlore.dev>
References: <160456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160456#issuecomment-1043310635
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. The only thing I see below is that `python310Packages.typical` builds on master at dcbacb0f628f so might want to check that this change hasn't caused a regression.

Result of `nixpkgs-review pr 160456` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python310Packages.pymatgen-lammps
- python310Packages.sslyze
- python39Packages.pymatgen-lammps
- python39Packages.sslyze
- sslyze
- wapiti

  10 packages failed to build:

- cmake-language-server
- input-remapper
- python310Packages.napari
- python310Packages.ormar
- python310Packages.slowapi
- python310Packages.typical
- python39Packages.ormar
- python39Packages.slowapi
- python39Packages.typical
- theharvester

  74 packages built:

- cfripper
- dyndnsc
- home-assistant-component-tests.elgato
- home-assistant-component-tests.intellifire
- home-assistant-component-tests.open_meteo
- home-assistant-component-tests.pvoutput
- home-assistant-component-tests.rdw
- home-assistant-component-tests.tailscale
- home-assistant-component-tests.xbox
- napari (python39Packages.napari)
- nimbo
- python310Packages.castepxbin
- python310Packages.cirq
- python310Packages.cirq-rigetti
- python310Packages.dependency-injector
- python310Packages.elgato
- python310Packages.fastapi
- python310Packages.hypothesis-auto
- python310Packages.intellifire4py
- python310Packages.jedi-language-server
- python310Packages.json-logging
- python310Packages.monty
- python310Packages.open-meteo
- python310Packages.pvo
- python310Packages.pycfmodel
- python310Packages.pydantic
- python310Packages.pygls
- python310Packages.pymatgen
- python310Packages.pyquil
- python310Packages.qcelemental
- python310Packages.qcengine
- python310Packages.qcs-api-client
- python310Packages.spacy
- python310Packages.spacy-loggers
- python310Packages.sumo
- python310Packages.tailscale
- python310Packages.textacy
- python310Packages.thinc
- python310Packages.vehicle
- python310Packages.wandb
- python310Packages.xbox-webapi
- python39Packages.castepxbin
- python39Packages.cirq
- python39Packages.cirq-rigetti
- python39Packages.dependency-injector
- python39Packages.elgato
- python39Packages.fastapi
- python39Packages.hypothesis-auto
- python39Packages.intellifire4py
- python39Packages.jedi-language-server
- python39Packages.json-logging
- python39Packages.monty
- python39Packages.open-meteo
- python39Packages.pvo
- python39Packages.pycfmodel
- python39Packages.pydantic
- python39Packages.pygls
- python39Packages.pymatgen
- python39Packages.pyquil
- python39Packages.qcelemental
- python39Packages.qcengine
- python39Packages.qcs-api-client
- python39Packages.spacy
- python39Packages.spacy-loggers
- python39Packages.spacy-transformers
- python39Packages.sumo
- python39Packages.tailscale
- python39Packages.textacy
- python39Packages.thinc
- python39Packages.vehicle
- python39Packages.wandb
- python39Packages.xbox-webapi
- soco-cli
- stacs
