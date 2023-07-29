From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Make condition clearer
Date: Sat, 29 Jul 2023 23:52:03 +0000
Message-ID: <245807.c1656967074@nixpkgs.nixlore.dev>
In-Reply-To: <245807@nixpkgs.nixlore.dev>
References: <245807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245807#issuecomment-1656967074
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think it's something with bisect and less likely with this commit. If I do more thorough bisect with `--rebuild` then it still fails with this change reverted. Bisect lands on more plausible commit 3d66844c2de9f7d2e11e78225cfc7dcdd67109d7 `gcc: revert "do not install sys-include headers for cross-compilers."`.
