From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: 0.47.04 -> 0.47.05
Date: Sat, 19 Jun 2021 16:03:42 +0000
Message-ID: <114710.c864424768@nixpkgs.nixlore.dev>
In-Reply-To: <114710@nixpkgs.nixlore.dev>
References: <114710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114710#issuecomment-864424768
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why, but launching the game with gdb, I was able to determine that the crash was coming from unfuck. For now, I just chose to alias the 0.47.05 to 0.47.04 release, and it seems to have fixed everything... (probably gtk3 related failures, not sure).

Anyway, the game launches as expected now, sound works. However, the lazy-noob packing doesn't seem to work (themes don't load)

EDIT: clearing ~/.local/share/df_linux fixes the theming issues. Likely stale info was lingering.  **WARNING** `~/.local/share/df_linux/data/save/` contains your saves, so make sure to keep onto that if you want to save your previous games.
