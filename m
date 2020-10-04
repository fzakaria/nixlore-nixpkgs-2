From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.localzone: Downgrade dnspython dependency
Date: Sun, 04 Oct 2020 14:57:13 +0000
Message-ID: <99496.c703267518@nixpkgs.nixlore.dev>
In-Reply-To: <99496@nixpkgs.nixlore.dev>
References: <99496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99496#issuecomment-703267518
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. What is broken, was broken before as well. `Lexicon` has alot of tests fail with regard to `localzone` though.

Result of `nixpkgs-review pr 99496` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- ape
- lexicon

  2 packages built:

- python37Packages.localzone
- python38Packages.localzone
