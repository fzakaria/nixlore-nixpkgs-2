From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remake: 4.1 -> 4.3
Date: Sun, 18 Apr 2021 17:30:46 +0000
Message-ID: <119737.c822028529@nixpkgs.nixlore.dev>
In-Reply-To: <119737@nixpkgs.nixlore.dev>
References: <119737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119737#issuecomment-822028529
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably should use a release tarball, rather than a "release tag".

It is apparently [what they recommend](https://github.com/rocky/remake/issues/46#issuecomment-532922782) and what was used beforehand.

For a list of releases:

 - https://sourceforge.net/projects/bashdb/files/remake/

Doing so probably will remove the need for many of the added code to the derivation.

Note that it *appears* that they *also* host the produced tarballs on GitHub. Those would **not** use fetchFromGitHub, which is strictly concerned with getting the source from a git revision off of GitHub. [Look under *assets*](https://github.com/rocky/remake/releases/tag/release_4.3%2Bdbg-1.5). The URLs contain `.../releases/download/...`.

When a project releases source tarballs, it is preferred to use them.
