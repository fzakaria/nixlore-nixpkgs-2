From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: strip kernel to avoid reference cycles
Date: Tue, 16 May 2023 07:32:35 +0000
Message-ID: <228018.c1549148259@nixpkgs.nixlore.dev>
In-Reply-To: <228018@nixpkgs.nixlore.dev>
References: <228018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228018#issuecomment-1549148259
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais [wrote](https://github.com/NixOS/nixpkgs/pull/228018#pullrequestreview-1406908571)

> > This is what I was trying to avoid — I'd rather have the stripping done by the kernel build system where it supports it, because they'll do a better job of setting the right flags, I think.

I know that, stylistically, you were trying to avoid doing things this way, but no other solutions for the breakage caused by https://github.com/NixOS/nixpkgs/pull/221707 have arisen.  I can't get anything else to work and I have run out of time.
