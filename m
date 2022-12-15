From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust toolchain can't build hello world crate on `aarch64-darwin`
Date: Thu, 15 Dec 2022 18:47:58 +0000
Message-ID: <206242.c1353551916@nixpkgs.nixlore.dev>
In-Reply-To: <206242@nixpkgs.nixlore.dev>
References: <206242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206242#issuecomment-1353551916
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. This has nothing to do with rustup, FWIW, you're using Nixpkgs' Cargo.
2. This is expected behavior (but is addressed with 1.66), you can fix it by adding `libiconv` to your environment.

I'll keep this open until 1.66 hits unstable.
