From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Add fetchpijul function.
Date: Tue, 11 Jul 2023 13:58:31 +0000
Message-ID: <240808.c1630886454@nixpkgs.nixlore.dev>
In-Reply-To: <240808@nixpkgs.nixlore.dev>
References: <240808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240808#issuecomment-1630886454
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nrabulinski I asked the IRC, irc://libera.chat/#darcs, over the weekend & they mentioned

> ```
> Heffalump  you mean the repo state at the point of that patch? I don't think the UI has a way to do that. You'd have to make a branch first.
> Heffalump  Also patches are reorderable in darcs (that's kind of the point) so a patch hash doesn't identify a unique repo state
> …
> Heffalump  Ah, that'll be annoying for nix, hmm
> ```

This is what lit up the 💡 which _does_ seem to be the exact issue. They are both based on “Patch Theory” & I’m sure there are some whitepaper where they draw similar inspiration from. They don’t share any code in their code bases, but I would think that given the similar philosophies, they would share quite a bit in the ergonomics with the Nix side of things—much like how Git and Mercurial can share concepts (as they are both supported as Flake inputs options, whereas darcs and Pijul do not).
