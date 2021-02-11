From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starlette: 0.13.8 -> 0.14.2
Date: Thu, 11 Feb 2021 02:36:39 +0000
Message-ID: <112701.c777169695@nixpkgs.nixlore.dev>
In-Reply-To: <112701@nixpkgs.nixlore.dev>
References: <112701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112701#issuecomment-777169695
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, because nixpkgs-review by @r-rmcgibbo didn't take the uvloop fixes on the target branch into account.

Result of `nixpkgs-review pr 112701` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python37Packages.fastapi
- python38Packages.fastapi

  3 packages built:

- python37Packages.starlette
- python38Packages.starlette
- python39Packages.starlette
