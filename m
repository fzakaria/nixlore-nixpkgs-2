From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: fix cross-compiling on darwin
Date: Wed, 22 Feb 2023 06:18:02 +0000
Message-ID: <216450.c1439494671@nixpkgs.nixlore.dev>
In-Reply-To: <216450@nixpkgs.nixlore.dev>
References: <216450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216450#issuecomment-1439494671
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [zstd](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/compression/zstd/default.nix?rgh-link-date=2023-02-22T06%3A11%3A17Z#L93) cross-build fine without this prefix.
> 
> Huh, that is weird, as even the hook it uses [specifies the prefix](https://github.com/NixOS/nixpkgs/blob/30c3b9090343497f0c1eeaad104461db7e1e95e0/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh#L26).
> 
> I assume I can reproduce this by just trying to cross build from x86_64-darwin to aarch64-darwin?

yes, that's what I'm doing.
