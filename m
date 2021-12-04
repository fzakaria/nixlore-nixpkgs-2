From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-annex: 8.20211117 -> 8.20211123
Date: Sat, 04 Dec 2021 17:40:58 +0000
Message-ID: <148603.c986064743@nixpkgs.nixlore.dev>
In-Reply-To: <148603@nixpkgs.nixlore.dev>
References: <148603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148603#issuecomment-986064743
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't experience any test failures, in fact I can just substitute git-annex from the binary cache. What platform are you on?

At the very least, [master and nixos-unstable-small don't have it](https://hydra.nixos.org/build/160712361). It seems like the 8.20211117 build and tests are expected to fail as long as git is at 2.34.0, so I'm not sure what channel you could be substituting it from?
