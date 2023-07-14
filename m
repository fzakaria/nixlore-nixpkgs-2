From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test.cross.mbuffer: init
Date: Fri, 14 Jul 2023 19:52:43 +0000
Message-ID: <243248.c1636345136@nixpkgs.nixlore.dev>
In-Reply-To: <243248@nixpkgs.nixlore.dev>
References: <243248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243248#issuecomment-1636345136
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm still working on fixing this.  It is the grand daddy of libgcc-glibc-insanity corner-cases, it exercises the weirdest codepath in that circularly-dependent pair of packages.  Thank you for finding it.

If you're desperate for a fix I have a few hacks that work but are not mergeable.
