From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "qutebrowser: 2.5.4 -> 3.0.0""
Date: Sat, 26 Aug 2023 21:04:21 +0000
Message-ID: <251668.c1694501191@nixpkgs.nixlore.dev>
In-Reply-To: <251668@nixpkgs.nixlore.dev>
References: <251668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251668#issuecomment-1694501191
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hence I'm merging this now and ask you to wait for comments before making changes, just like @rnhmjoj should have waited before merging #250171.
> 
> Rules for thee but not for me....

Not true. I'm only undoing something that was done just a second ago so we can have a discussion before (potentially) making that change again.

> > If you end up accidentally downgrading from running Qt 6 to Qt 5,
> > the underlying Chromium will discard your browsing data (such as
> > cookies). **qutebrowser will warn about this while starting**
> 
> You get a warning, and even if you ignore it it's just the cookies.

Exactly, data loss. If we want the warning to be effective at all we'd at least have to tell people about the existence of `qutebrowser-qt6` in it.
