From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] textadept:11.4 -> 12.0
Date: Sun, 05 Feb 2023 19:35:17 +0000
Message-ID: <214780.c1418246444@nixpkgs.nixlore.dev>
In-Reply-To: <214780@nixpkgs.nixlore.dev>
References: <214780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214780#issuecomment-1418246444
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This needs to be split up into more descriptive comments, it seems like you're doing a lot more than the comment additions :)

Sorry, the commit message is just from my most recent commit to my repo, which only affected comments.

Here's a summary of the changes I made:

1. I modified `default.nix` to use CMAKE instead of Make. This is required for the new version of Textadept.
2. I also removed the support for a curses version of Textadept from `default.nix`.
3. I updated `deps.nix` with the new dependencies.
4. Since the new version of Textadept uses QT instead of GTK, I modified `all-packages.nix` to use `libsForQt5.callPackage` instead of `callPackage`.
5. I added an alias to `aliases.nix`, but seems that should be removed.
