From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Feb 2023 17:57:23 +0000
Message-ID: <209870.c1427093385@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1427093385
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does "external GCC bootstrap" mean? It's not clear from the PR description.

(Squashed and) updated with the above paragraph below as a new "Summary" section.  Suggestions for better terminology are welcome.

> By default, when you type `make`, GCC will compile itself three times.  This PR inhibits that behavior by activating GCC's `--disable-internal-bootstrap` flag and implements the triple-rebuild using Nix rather than `make`/`sh`.
