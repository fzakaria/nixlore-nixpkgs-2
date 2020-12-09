From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igraph: 0.8.4 -> 0.8.5
Date: Wed, 09 Dec 2020 21:24:57 +0000
Message-ID: <106417.c742072484@nixpkgs.nixlore.dev>
In-Reply-To: <106417@nixpkgs.nixlore.dev>
References: <106417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106417#issuecomment-742072484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 106417` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python39Packages.kmapper
- python39Packages.scikit-tda

  12 packages built:

- hal-hardware-analyzer
- igraph
- python37Packages.cozy
- python37Packages.kmapper
- python37Packages.python-igraph
- python37Packages.scikit-tda
- python38Packages.cozy
- python38Packages.kmapper
- python38Packages.python-igraph
- python38Packages.scikit-tda
- python39Packages.cozy
- python39Packages.python-igraph

Build failures are because python3.9-kmapper fails to build.
