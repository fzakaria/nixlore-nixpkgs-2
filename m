From: "ianthehenry" <ianthehenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Clarifying edits to cross-compilation docs
Date: Sun, 04 Jul 2021 14:54:55 +0000
Message-ID: <127115.c873606413@nixpkgs.nixlore.dev>
In-Reply-To: <127115@nixpkgs.nixlore.dev>
References: <127115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127115#issuecomment-873606413
X-GitHub-Login: ianthehenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben You may have seen this post already, but just in case: the first and most confusing explanation of cross-compilation in the manual is actually in Chapter 6. [Trying to read that section](https://ianthehenry.com/posts/how-to-learn-nix/the-standard-environment/) was the primary source of my frustration in the summary (ctrl-F "offset").

The [actual cross-compilation chapter made better reading](https://ianthehenry.com/posts/how-to-learn-nix/cross-compilation/), for the most part, although the section on bootstrapping completely lost me. That said, I admire any effort to clarify it, and I think the changes you've made so far certainly do increase the legibility a bit.

For me I think that a concrete example would be very helpful -- I tried to cross-compile a trivial package and was unable to. I don't know if I was doing something completely wrong, if I just got unlucky, if Linux is not a reasonable target platform, or what. (I expect that cross-compilation mostly exists for microcontrollers, but that's harder for someone like me (who just wants to see how it works) to experiment with.)
