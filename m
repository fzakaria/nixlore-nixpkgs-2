From: "Stupremee" <Stupremee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to use cargo-binutils ?
Date: Sun, 09 May 2021 05:22:08 +0000
Message-ID: <122166.c835690547@nixpkgs.nixlore.dev>
In-Reply-To: <122166@nixpkgs.nixlore.dev>
References: <122166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122166#issuecomment-835690547
X-GitHub-Login: Stupremee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yea that might be the problem. It's a component of the Rust toolchain, which you can install using either rustup or something like [rust-overlay](https://github.com/oxalica/rust-overlay). I do not know how to do this with "normal" Nix.
