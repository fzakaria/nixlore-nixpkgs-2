From: "gpanders" <gpanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fnlfmt: init
Date: Wed, 04 Aug 2021 13:31:35 +0000
Message-ID: <132612.c892661258@nixpkgs.nixlore.dev>
In-Reply-To: <132612@nixpkgs.nixlore.dev>
References: <132612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132612#issuecomment-892661258
X-GitHub-Login: gpanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `fnlfmt` Makefile uses a [vendored version of `fennel`](https://git.sr.ht/~technomancy/fnlfmt/tree/main/item/Makefile#L3) which won't work because that version of fennel has a hardcoded `#!/usr/bin/env` shebang. I just rewrote the `buildPhase` to do what the Makefile does but using the Nix provided version of `fennel` instead.
