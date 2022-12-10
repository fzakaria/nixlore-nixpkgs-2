From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.rapidfuzz: 2.13.3 -> 2.13.4
Date: Sat, 10 Dec 2022 21:52:55 +0000
Message-ID: <205527.c1345391879@nixpkgs.nixlore.dev>
In-Reply-To: <205527@nixpkgs.nixlore.dev>
References: <205527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205527#issuecomment-1345391879
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the aarch64-darwin machines are backlogged, I ran this locally. Only failure is in `poetry`, which is unrelated.

Result of `nixpkgs-review pr 205527` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.elegy
- python39Packages.elegy

  2 packages failed to build:

- python310Packages.poetry
- python39Packages.poetry

  7 packages built:

- python310Packages.cleo
- python310Packages.levenshtein
- python310Packages.rapidfuzz
- python39Packages.cleo
- python39Packages.levenshtein
- python39Packages.rapidfuzz
- spotdl
