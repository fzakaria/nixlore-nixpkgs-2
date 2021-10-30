From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc cross-compiles from i686 don't support LTO? (efibootmgr fails to cross-compile from i686)
Date: Sat, 30 Oct 2021 22:52:39 +0000
Message-ID: <143901.c955604268@nixpkgs.nixlore.dev>
In-Reply-To: <143901@nixpkgs.nixlore.dev>
References: <143901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143901#issuecomment-955604268
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your buildPlatform modification appears to be correct, as the enableLTO setting depends on gcc's hostPlatform rather than its targetPlatform

I agree that that's the effect, but is that the intent? Is LTO a problem on i686 hosts or i686 targets, or both? It looks like this was first introduced in 22284b07 by @vcunat who might have some additional context for the change.
