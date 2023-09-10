From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Add list-generations
Date: Sun, 10 Sep 2023 13:11:22 +0000
Message-ID: <250501.c1712810816@nixpkgs.nixlore.dev>
In-Reply-To: <250501@nixpkgs.nixlore.dev>
References: <250501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250501#issuecomment-1712810816
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `nixos-rebuild` command has been given a `list-generations` subcommand. See `man nixos-rebuild` for more details.

A lot better than my suggestion!

> Squash it all to a single commit, and mention in the commit that the release notes were added.

I did. The only other thing I fixed was that I just saw an inconsistency in the man page where I had exactly the `Op --json` instead of `Op Fl -json`. I changed this, so it is in line with all the other places of this man page
