From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: propagate libiconv on darwin
Date: Mon, 14 Nov 2022 19:13:48 +0000
Message-ID: <190093.c1314251250@nixpkgs.nixlore.dev>
In-Reply-To: <190093@nixpkgs.nixlore.dev>
References: <190093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190093#issuecomment-1314251250
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found this in the [pending Rust 1.66 release notes](https://github.com/rust-lang/rust/pull/104405/commits/83292ae00703e2179f4d228d99d7ae5163ad09bb) interesting:

- [Update libstd's libc to 0.2.135 (to make `libstd` no longer pull in `libiconv.dylib` on Darwin)](https://github.com/rust-lang/rust/pull/103277/)

I don't know if this impacts what we choose to do here.
