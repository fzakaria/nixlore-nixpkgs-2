From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave-kernel: 0.32.0 -> 0.34.2
Date: Mon, 18 Apr 2022 22:59:42 +0000
Message-ID: <164189.c1101835913@nixpkgs.nixlore.dev>
In-Reply-To: <164189@nixpkgs.nixlore.dev>
References: <164189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164189#issuecomment-1101835913
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we default to octaveFull?

If you mean changing the argument [here](https://github.com/NixOS/nixpkgs/blob/9749d34ac03650c712848a1fc2188e496e87c3f0/pkgs/applications/editors/jupyter-kernels/octave/default.nix#L6) to `octaveFull`, I think we should probably not? It seems like `octave` and `octaveFull` are separate derivations in `all-packages.nix` for a reason and the best default is to be consistent with that.

I don't want to block this PR so I'll accept my review, even though I haven't worked out why I'm having plotting problems on my setup. Thanks for keeping this up to date!
