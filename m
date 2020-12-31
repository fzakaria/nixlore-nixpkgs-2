From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: init diet, irmin-chunk, mirage-block-combinators, mirage-block-ramdisk, mirage-block-unix, wodan
Date: Thu, 31 Dec 2020 14:11:33 +0000
Message-ID: <107667.c752968417@nixpkgs.nixlore.dev>
In-Reply-To: <107667@nixpkgs.nixlore.dev>
References: <107667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107667#issuecomment-752968417
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All commits but the last one have been merged (`irmin-chunk` is added by 9b2ddc9ad0b528513b4fa17ee4695a9055e0a15c).

Unfortunately, `wodan-irmin` won’t build:

> Error: Library "io-page-unix" not found.
