From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer-unwrapped: 2022-04-04 -> 2022-04-11
Date: Mon, 11 Apr 2022 20:54:02 +0000
Message-ID: <168274.r938578621@nixpkgs.nixlore.dev>
In-Reply-To: <168274@nixpkgs.nixlore.dev>
References: <168274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168274#pullrequestreview-938578621
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LSP works with neovim, but inlay hint seems not working, probably due to [the protocol impl change](https://github.com/rust-analyzer/rust-analyzer/commit/d3d62671127daf1b1cc13e040b61f1ec715fd29b).
I'd think it's an issue of neovim, and this package should be fine.

Reviewed-by: oxalica <oxalica@users.noreply.github.com>
