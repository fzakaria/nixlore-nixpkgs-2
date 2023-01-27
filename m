From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wandb: 0.13.7 -> 0.13.9
Date: Fri, 27 Jan 2023 07:23:22 +0000
Message-ID: <212848.c1406117192@nixpkgs.nixlore.dev>
In-Reply-To: <212848@nixpkgs.nixlore.dev>
References: <212848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212848#issuecomment-1406117192
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

spacy-loggers now builds, dalle-mini is failing because of an existing build error with chex, and spacy/textacy failing due to blis (see linked PR above)

Result of `nixpkgs-review pr 212848` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.dalle-mini
- python310Packages.spacy
- python310Packages.spacy-transformers
- python310Packages.textacy

  2 packages built:

- python310Packages.spacy-loggers
- python310Packages.wandb
