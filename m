From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bootstrapFiles` should be updated periodically to avoid arcane bugs in stale binaries
Date: Sun, 22 Oct 2023 09:49:00 +0000
Message-ID: <253713.c1774048283@nixpkgs.nixlore.dev>
In-Reply-To: <253713@nixpkgs.nixlore.dev>
References: <253713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253713#issuecomment-1774048283
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I wonder if reverting #238154 is still an option.
> 
> No, it is not.
> 
> > It brought in quite a few regressions for various cross-targets.
> 
> Love that vague wording there. Care to provide a list of unfixed regressions?

The comment list of original PR contains it. This very thread contains some of it. But I can do it again:
- https://github.com/NixOS/nixpkgs/issues/243614
- https://github.com/NixOS/nixpkgs/issues/252590

And a few past examples that required workarounds for toolchains that used to build successfully:
- https://github.com/NixOS/nixpkgs/issues/243613
- https://github.com/NixOS/nixpkgs/issues/243326
