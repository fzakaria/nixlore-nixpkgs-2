From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: reenable haskell syntax highlighting support
Date: Sun, 02 Jan 2022 21:17:59 +0000
Message-ID: <152279.c1003776649@nixpkgs.nixlore.dev>
In-Reply-To: <152279@nixpkgs.nixlore.dev>
References: <152279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152279#issuecomment-1003776649
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should the default `language.toml` be also patched to enable haskell-highlighting?
Otherwise everyone has to populate `~/.config/helix/language.toml` with uncommented haskell block.
What about reverting https://github.com/helix-editor/helix/commit/59f94d13b8d61ce338ecf4957c6b4ad945021009 instead?

I'd like at least a successful test report from aarch64-darwin.
