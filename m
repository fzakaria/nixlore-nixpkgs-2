From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Add list-generations
Date: Sun, 10 Sep 2023 13:03:13 +0000
Message-ID: <250501.c1712808824@nixpkgs.nixlore.dev>
In-Reply-To: <250501@nixpkgs.nixlore.dev>
References: <250501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250501#issuecomment-1712808824
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar Should I add an entry in [the release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md?rgh-link-date=2023-09-10T12%3A57%3A31Z)?

Yes why not.

> Which section - Highlights?

Definitely good idea, not in the commit message only. I'd do something like this:

In `rl-2311.section.md`:

```markdown
The `nixos-rebuild` command has been given a `list-generations` subcommand. See `man nixos-rebuild` for more details.
```

Squash it all to a single commit, and mention in the commit that the release notes were added.
