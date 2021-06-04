From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix (cross) i686-netbsd
Date: Fri, 04 Jun 2021 17:06:17 +0000
Message-ID: <125234.c854879673@nixpkgs.nixlore.dev>
In-Reply-To: <125234@nixpkgs.nixlore.dev>
References: <125234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125234#issuecomment-854879673
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Furthermore, per conventions this should be `i686-unknown-netbsd-elf` if some sort of distinguisher is really necessarily.

~Is that the convention?  I've only ever seen the fourth triple member used for libc, and there were no matches when I looked for "-elf" in config.guess.~

Edit: I suppose there's the gnueabihf mess.
