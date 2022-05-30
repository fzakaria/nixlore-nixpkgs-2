From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.structlog: remove unused depedency, little cleanup
Date: Mon, 30 May 2022 03:41:01 +0000
Message-ID: <175389.c1140658108@nixpkgs.nixlore.dev>
In-Reply-To: <175389@nixpkgs.nixlore.dev>
References: <175389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175389#issuecomment-1140658108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 175389` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and already failed to build on hydra master:

- python310Packages.graphite_api: log was empty
- python310Packages.influxgraph: log was empty
- python39Packages.graphite_api: log was empty
- python39Packages.influxgraph: log was empty

8 packages built:

- haskellPackages.nvfetcher
- nvchecker (python39Packages.nvchecker)
- nvfetcher
- python310Packages.elastic-apm
- python310Packages.nvchecker
- python310Packages.structlog
- python39Packages.elastic-apm
- python39Packages.structlog
