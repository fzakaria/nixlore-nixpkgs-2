From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Fri, 24 Feb 2023 07:43:54 +0000
Message-ID: <209870.c1442979380@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1442979380
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, latest push has [the "big" commit](https://github.com/NixOS/nixpkgs/pull/209870/commits/4dd56c9aad095056aa02ddd5d47c921bccfe988d) down to 137 non-comment lines (plus 168 lines of comments).  @trofi, should be a manageable size for another pass of reviewing when you get a chance.

Note: a lot of the commits that were broken out into other PRs, and merged, have not "rebased away" because I'm currently working off of `master` as [advised earlier](https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1435512860).

All but the last five (unreverted) commits in the series are either already merged or in separate PRs.
