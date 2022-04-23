From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Sat, 23 Apr 2022 10:55:48 +0000
Message-ID: <155851.c1107452036@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1107452036
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless you are expecting something specific and (relatively) small part of flakes to be put in cement, I don't see a point in waiting for flake RFC.

I think some minor improvements are likely to happen from the RFC (or little changes and Nixpkgs stays as it is with very limited flake _reliance_ even if with full flake interface _provided_) — just because of how quickly things get tense specifically about ignoring the feedback every time, and the discussions seems to be focused on the parts that are indeed most questionable.

My real motivation is: I _expect_ monorepo separation to go badly, so I want to defer any effort until the enthusiasts collect all the problems.

> This could be skipped and let's just distribute the json file directly, but it's another manual step... Not sure.

Well, not even distribute, commit…

I do not know where import-from-derivation that you use here will go (in terms of Nixpkgs/Hydra), so I think in terms of it not being allowed in Nixpkgs proper.
