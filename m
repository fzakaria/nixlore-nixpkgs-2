From: "dryya" <dryya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zyrthm: Stuck at initial configuration
Date: Tue, 22 Aug 2023 20:49:42 +0000
Message-ID: <250804.c1688913483@nixpkgs.nixlore.dev>
In-Reply-To: <250804@nixpkgs.nixlore.dev>
References: <250804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250804#issuecomment-1688913483
X-GitHub-Login: dryya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://todo.sr.ht/~alextee/zrythm-bug/1096

alextee:
> your dconf backend is broken. zrythm can't connect to it to save/load settings.

me:
> Turns out it was as simple as `programs.dconf.enable = true;`.
