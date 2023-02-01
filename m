From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 01 Feb 2023 02:42:47 +0000
Message-ID: <209870.c1411374030@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1411374030
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I see no guarantee that GCC 11+ can still be easily patched
> 
> Here is your guarantee:
> 
> > GCC could of course build against older glibc or non-glibc

The easiness is still not clear to me.

Let me take a step back: if you think you can sort this out with every GCC and glibc update, consider adding yourself to the GCC team, and add the patch(es) for GCC 12, then this PR is good for me.

EDIT: To be clear, not doing this will block #206907 from building stdenv on x86_64-linux.
