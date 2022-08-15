From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pytest-httpserver: 1.0.4 -> 1.0.5
Date: Mon, 15 Aug 2022 09:48:16 +0000
Message-ID: <184500.c1214831975@nixpkgs.nixlore.dev>
In-Reply-To: <184500@nixpkgs.nixlore.dev>
References: <184500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184500#issuecomment-1214831975
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 184500` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and already failed to build on hydra master:

- ioccheck: log was empty
- maigret: log was empty

16 packages built:

- autosuspend
- faraday-cli
- gpodder
- home-assistant-component-tests.solax
- python310Packages.pytest-httpserver
- python310Packages.simple-rest-client
- python310Packages.solax
- python310Packages.vt-py
- python310Packages.weconnect
- python310Packages.weconnect-mqtt
- python39Packages.pytest-httpserver
- python39Packages.simple-rest-client
- python39Packages.solax
- python39Packages.vt-py
- python39Packages.weconnect
- python39Packages.weconnect-mqtt

---

* Fixed build for ioccheck: https://github.com/NixOS/nixpkgs/pull/186776
* Fixed build for maigret: https://github.com/NixOS/nixpkgs/pull/186778

EDIT: `ioccheck` & `maigret` fixes are both merged into `master` now
