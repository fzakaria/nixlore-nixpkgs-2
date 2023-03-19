From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 19 Mar 2023 09:23:15 +0000
Message-ID: <209870.c1475166452@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1475166452
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last two commits (which github is unfortunately timelining as part of the force-push):

- 111988ea82ef9ef4b8c35cc6be227e3392c47b2d has no effect on eval; it is just a readability improvement and more commenting.

- 06af54ab1a9efc612c07b4da40d532aea19cf455 fixes the `tests.cc-wrapper-gcc{6,7,9}` test failures.  It does not affect eval for `stdenv` (no change to `stdenv.drvPath`).
