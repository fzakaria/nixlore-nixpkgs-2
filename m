From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.pendulum: fix build and add tests
Date: Tue, 11 Aug 2020 19:34:33 +0000
Message-ID: <95211.c672221680@nixpkgs.nixlore.dev>
In-Reply-To: <95211@nixpkgs.nixlore.dev>
References: <95211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95211#issuecomment-672221680
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Everything broken was also broken before.

Result of `nixpkgs-review pr 95211` [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:
- apache-airflow (python37Packages.apache-airflow)

- ape

- buku

- python37Packages.qasm2image

- python37Packages.qiskit

- python38Packages.qasm2image

- python38Packages.qiskit

  44 packages built:
- azure-cli

- google-music-scripts

- http-prompt

- httpie

- lexicon

- nvchecker (python38Packages.nvchecker)

- papis (python38Packages.papis)

- python37Packages.audio-metadata

- python37Packages.duecredit

- python37Packages.flask-common

- python37Packages.google-music

- python37Packages.google-music-proto

- python37Packages.google-music-utils

- python37Packages.habanero

- python37Packages.httpbin

- python37Packages.knack

- python37Packages.maya

- python37Packages.nvchecker

- python37Packages.papis

- python37Packages.pendulum

- python37Packages.poetry-core

- python37Packages.pytest-httpbin

- python37Packages.qiskit-ibmq-provider

- python37Packages.secure

- python37Packages.tbm-utils

- python37Packages.toggl-cli

- python37Packages.vcrpy

- python38Packages.audio-metadata

- python38Packages.duecredit

- python38Packages.flask-common

- python38Packages.google-music

- python38Packages.google-music-proto

- python38Packages.google-music-utils

- python38Packages.habanero

- python38Packages.httpbin

- python38Packages.knack

- python38Packages.maya

- python38Packages.pendulum

- python38Packages.poetry-core

- python38Packages.pytest-httpbin

- python38Packages.qiskit-ibmq-provider

- python38Packages.secure

- python38Packages.tbm-utils

- python38Packages.vcrpy
