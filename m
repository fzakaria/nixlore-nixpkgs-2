From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/platforms.nix: use "32" instead of "o32" for mips32 ABI
Date: Wed, 27 Jul 2022 18:45:36 +0000
Message-ID: <170736.c1197226160@nixpkgs.nixlore.dev>
In-Reply-To: <170736@nixpkgs.nixlore.dev>
References: <170736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170736#issuecomment-1197226160
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My command above only fails in the very last build step.

Oh, in that case it isn't #168650, and I think Hydra will be fine (but still checking anyways -- about halfway built).

I seem to recall running into that error before... `release-cross.nix` is pretty convoluted, but it boiled down to `bootstrapTools` being an attrset-of-derivations, one of which tries to execute the tools.
