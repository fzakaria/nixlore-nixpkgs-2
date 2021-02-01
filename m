From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Mon, 01 Feb 2021 03:23:52 +0000
Message-ID: <107440.c770537998@nixpkgs.nixlore.dev>
In-Reply-To: <107440@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#issuecomment-770537998
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I've not yet weighed in on this one... I generally prefer the mix2nix approach over fetchMixDeps, though I haven't followed the evolution of Rust support in Nix lately, and maybe there's something similar there. I'd be curious to compare this with `buildGoModule` too.
