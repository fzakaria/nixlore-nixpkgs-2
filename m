From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: fix cross-compiling on darwin
Date: Wed, 22 Feb 2023 06:11:17 +0000
Message-ID: <216450.c1439489478@nixpkgs.nixlore.dev>
In-Reply-To: <216450@nixpkgs.nixlore.dev>
References: <216450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216450#issuecomment-1439489478
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have an example in mind? I assume you mean when cross-compiling -- that does sound weird.

[zstd](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/compression/zstd/default.nix#L93) cross-build fine without this prefix.
