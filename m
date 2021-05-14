From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eukleides: Fix build, expose tex package
Date: Fri, 14 May 2021 09:44:50 +0000
Message-ID: <122322.c841137042@nixpkgs.nixlore.dev>
In-Reply-To: <122322@nixpkgs.nixlore.dev>
References: <122322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122322#issuecomment-841137042
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding a `makeWrapper` sounds like a good idea, what about setting `TEXINPUTS` to `"$tex/tex/latex/eukleides"` instead of creating a single-purpose `texlive.combine`? It should be cheaper, and it does not require a fixed point. You can still inject `texLive` in `PATH` if that's needed.

The fixpoint is still required if this package is still to expose its TeX package, right? Not sure if that is worth it though.
