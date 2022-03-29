From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: support cross-compilation
Date: Tue, 29 Mar 2022 10:21:45 +0000
Message-ID: <148618.c1081696615@nixpkgs.nixlore.dev>
In-Reply-To: <148618@nixpkgs.nixlore.dev>
References: <148618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148618#issuecomment-1081696615
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I [heard](https://github.com/NixOS/nixpkgs/pull/166199#issuecomment-1081692672) about this literally minutes after finishing #166219, which does the same thing.

I only looked over this PR briefly, but it looks a lot cleaner than mine.  I'm tired, I'll look more closely in the morning.

Maintainers, please merge this ~~(or else my PR, but probably this one)~~.  Gtk is the blocker that keeps a ton of stuff from cross-compiling.  Even if it isn't pretty it's better than nothing and unblocks work on enabling cross-compilation for all the stuff that depends on gtk.
