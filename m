From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctest: fix build with clang 16
Date: Sat, 15 Jul 2023 00:08:34 +0000
Message-ID: <243547.c1636574560@nixpkgs.nixlore.dev>
In-Reply-To: <243547@nixpkgs.nixlore.dev>
References: <243547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243547#issuecomment-1636574560
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 243547` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  21 packages marked as broken and skipped:

- pynitrokey
- pynitrokey.dist
- python310Packages.paperwork-backend
- python310Packages.paperwork-backend.dist
- python310Packages.paperwork-shell
- python310Packages.paperwork-shell.dist
- python311Packages.paperwork-backend
- python311Packages.paperwork-backend.dist
- python311Packages.paperwork-shell
- python311Packages.paperwork-shell.dist
- sublime-music
- sublime-music.dist
- wayfire
- wayfireApplications-unwrapped.wayfire
- wayfireApplications-unwrapped.wayfirePlugins.wayfire
- wayfireApplications-unwrapped.wayfirePlugins.wf-shell
- wayfireApplications-unwrapped.wcm
- wayfirePlugins.wayfire
- wayfirePlugins.wf-shell
- wcm
- wf-config

  4 packages failed to build:

- python310Packages.xtensor-python
- python310Packages.xtensor-python.dist
- python311Packages.xtensor-python
- python311Packages.xtensor-python.dist

  67 packages built:

- atomic-operator
- atomic-operator.dist
- creds
- creds.dist
- doctest
- ledger-autosync
- ledger-autosync.dist
- poetry
- poetry.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-up.dist
- python310Packages.autofaiss
- python310Packages.autofaiss.dist
- python310Packages.cleo
- python310Packages.cleo.dist
- python310Packages.fire
- python310Packages.fire.dist
- python310Packages.fuzzywuzzy
- python310Packages.fuzzywuzzy.dist
- python310Packages.jiwer
- python310Packages.jiwer.dist
- python310Packages.levenshtein
- python310Packages.levenshtein.dist
- python310Packages.nkdfu
- python310Packages.nkdfu.dist
- python310Packages.rapidfuzz
- python310Packages.rapidfuzz.dist
- python310Packages.syncedlyrics
- python310Packages.syncedlyrics.dist
- python310Packages.thefuzz
- python310Packages.thefuzz.dist
- trytond (python310Packages.trytond)
- trytond.dist (python310Packages.trytond.dist)
- python310Packages.videocr
- python310Packages.videocr.dist
- python311Packages.autofaiss
- python311Packages.autofaiss.dist
- python311Packages.cleo
- python311Packages.cleo.dist
- python311Packages.fire
- python311Packages.fire.dist
- python311Packages.fuzzywuzzy
- python311Packages.fuzzywuzzy.dist
- python311Packages.jiwer
- python311Packages.jiwer.dist
- python311Packages.levenshtein
- python311Packages.levenshtein.dist
- python311Packages.nkdfu
- python311Packages.nkdfu.dist
- python311Packages.rapidfuzz
- python311Packages.rapidfuzz.dist
- python311Packages.syncedlyrics
- python311Packages.syncedlyrics.dist
- python311Packages.thefuzz
- python311Packages.thefuzz.dist
- python311Packages.trytond
- python311Packages.trytond.dist
- python311Packages.videocr
- python311Packages.videocr.dist
- spotdl
- spotdl.dist
- taskflow
- xeus
- xtensor
- xtl
