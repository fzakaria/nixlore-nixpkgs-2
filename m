From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename `nixos-rebuild` to `nixos`
Date: Mon, 17 May 2021 09:24:14 +0000
Message-ID: <122715.c842168939@nixpkgs.nixlore.dev>
In-Reply-To: <122715@nixpkgs.nixlore.dev>
References: <122715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122715#issuecomment-842168939
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that, in the long term, we should have a `nixos` command that does everything the various `nixos-*` commands do now, à la `nix`. And IMO @kanashimia has a point that occupying the `nixos` names by renaming `nixos-rebuild` to it will make it harder to transition to that long term goal.

OTOH, we don't want perfect be the enemy of good, and considering https://github.com/NixOS/nixpkgs/issues/54188 is a few years old and hasn't seen progress, I wonder if we should just do what we can with the resources we have now (sounds a bit pessimistic maybe).

@domenkozar how do you see a migration from `nixos-rebuild` -> rename to `nixos` -> full-fledged `nixos` command?
