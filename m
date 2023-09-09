From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: add list option to list existing generations
Date: Sat, 09 Sep 2023 14:05:05 +0000
Message-ID: <242926.c1712519715@nixpkgs.nixlore.dev>
In-Reply-To: <242926@nixpkgs.nixlore.dev>
References: <242926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242926#issuecomment-1712519715
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there, nice idea! The `nixos-rebuild` manual has changed location, that's why the merge conflicts. Besides that:

> 5\. I think this change should be listed in the 23.11 release notes, what do you think?

I agree.

> 4\. Maybe I shouldn't stick to `nix-env`'s behavior, should I make the output more descriptive?

Totally, `nix-env` should be removed from the pages of history! And seriously: Many people are not familiar with `nix-env`'s behavior so it won't help them much to read that explanation you wrote.

> 2\. Is «**list**» a good name? I though about two possible names: **list-generations** (to be consistent with `nix-env`) and **history** to be consistent with the modern `nix` toolset. I think **list** is not very descriptive, however being short is surely a good thing.

I think `list` is a good, and short name. If in the future we'll add support to list other things besides generations, we can add sub arguments such as `nixos-rebuild list generations` or `nixos-rebuild list <something-else>`. Besides, nixos-rebuild only deals with system generations really, so I really can't imagine other interpretation to this word.

> 1. Flakes, whether it works with them correctly or not, I don't really know how to use `nixos-rebuild` with flakes, so any testing will be appreciated (and required if I'm honest)

I'm using flakes, and currently I have only 1 generation there, and I got probably the same behavior as you did. I don't think it makes a difference, because the generations are still located at the same place.
