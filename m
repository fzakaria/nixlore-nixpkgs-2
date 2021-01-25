From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elfutils: 0.180 -> 0.182, fix building under musl
Date: Mon, 25 Jan 2021 17:45:28 +0000
Message-ID: <110405.c766993663@nixpkgs.nixlore.dev>
In-Reply-To: <110405@nixpkgs.nixlore.dev>
References: <110405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110405#issuecomment-766993663
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure i understand, that's what i'm doing here, just pulling the minimum set of patches from alpine master- but the commit you refer to is also for an older ver of elfutils and has incompatible patches

Nothing wrong with that but we can condense that to maybe one or two fetchpatches. fetchpatch supports ``excludes`` and ``includes`` which takes file paths you want to remove or which you want to keep. I couldn't find a good documentation on that so you need to take a look ``pkgs/build-support/fetchpatch/default.nix`` for more details.

> the other bits I was just letting nixfmt do its thing, is that not suggested?

It takes 80 line lengths very serious and I don't like the line break style it does with ``url = \n **very long string**``.
