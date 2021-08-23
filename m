From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: enable build on aarch64-darwin (aka Apple Silicon)
Date: Mon, 23 Aug 2021 10:38:11 +0000
Message-ID: <135345.c903649750@nixpkgs.nixlore.dev>
In-Reply-To: <135345@nixpkgs.nixlore.dev>
References: <135345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135345#issuecomment-903649750
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> has mentioned to me that GHC doesn't like to be reverse bootstrapped

We already bootstrap GHC 8.8.4 using GHC 8.10.2 for aarch64 and musl: https://github.com/NixOS/nixpkgs/blob/076b80d0859de5bbcb60e03b7fde14b726994b10/pkgs/top-level/haskell-packages.nix#L60-L70
