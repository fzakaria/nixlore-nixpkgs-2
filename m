From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: unknown setting 'extra-sandbox-paths'
Date: Sun, 08 Nov 2020 09:26:09 +0000
Message-ID: <102632.c723551249@nixpkgs.nixlore.dev>
In-Reply-To: <102632@nixpkgs.nixlore.dev>
References: <102632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102632#issuecomment-723551249
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no! It seems like this breaks `boot.binfmt.emulatedSystems` support for building Nix packages! I have pushed a preliminary fix for it on [my own fork](https://github.com/kisik21/nixpkgs/blob/nix-fix-sandbox-paths/nixos/modules/services/misc/nix-daemon.nix), but it needs to be gated behind a version check, and I'm not sure how to do that.

There is also a branch that tracks nixos-unstable with the fix cherry-picked called [`unstable-fix-sandbox-paths`](https://github.com/kisik21/nixpkgs/tree/unstable-fix-sandbox-paths).
