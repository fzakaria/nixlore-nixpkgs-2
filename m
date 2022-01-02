From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: build with jemalloc
Date: Sun, 02 Jan 2022 17:02:35 +0000
Message-ID: <152731.c1003745707@nixpkgs.nixlore.dev>
In-Reply-To: <152731@nixpkgs.nixlore.dev>
References: <152731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152731#issuecomment-1003745707
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The official Rust build uses jemalloc on aarch64-darwin (https://github.com/rust-lang/rust/blob/acbe4443cc4c9695c0b74a7b64b60333c990a400/src/ci/github-actions/ci.yml#L456). I am a little concerned by nixpkgs still not using jemalloc on aarch64-darwin.

We could also switch on aarch64 as well.
