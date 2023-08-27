From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ps3iso-utils: init at 277db7de
Date: Sun, 27 Aug 2023 01:55:39 +0000
Message-ID: <251696.c1694545617@nixpkgs.nixlore.dev>
In-Reply-To: <251696@nixpkgs.nixlore.dev>
References: <251696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251696#issuecomment-1694545617
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I am unsure if a `buildInputs = lib.optionals stdenv.isDarwin [ Security ];` is required for this build to support Darwin. I would love a nixpkgs-review from that platform to verify.~~

This is not needed to build/run on Darwin.
