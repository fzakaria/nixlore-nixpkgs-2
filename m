From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnucash: Getting quotes is broken in 22.05
Date: Mon, 18 Jul 2022 23:17:58 +0000
Message-ID: <176230.c1188426335@nixpkgs.nixlore.dev>
In-Reply-To: <176230@nixpkgs.nixlore.dev>
References: <176230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176230#issuecomment-1188426335
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rski ... I see you added yourself as a maintainer. Any interest in taking a stab at this?

Per
> when I backport GnuCash's derivation from nixpkgs/master back to a known-good commit (https://github.com/NixOS/nixpkgs/commit/7b74a76d9b8d6dfc097a6578e3f3999392d7cfad), things appear ok. I'll continue digging.

I think we're being broken by a change somewhere related to `dontWrapGApps`.
