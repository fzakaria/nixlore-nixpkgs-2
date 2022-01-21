From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkShell broken when no nixpkgs flake or in NIX_PATH, and system's bash < 4.4
Date: Fri, 21 Jan 2022 01:54:55 +0000
Message-ID: <155706.c1018090575@nixpkgs.nixlore.dev>
In-Reply-To: <155706@nixpkgs.nixlore.dev>
References: <155706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155706#issuecomment-1018090575
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for information, usually the process to making a PR to stdenv is
make a PR against the staging branch with your changes.
People will review it, and then it gets added to the list of changes on the next `staging-next` iteration. Problems sometimes appear during the `staging-next` PR (which is just a group of staging changes together in a PR).
You don't need to try to rebuild everything on the PR as it would build too much, usually, you try to build a basic dependency like perl and if that works, then you leave the rest of the build to the `staging-next` PR.
