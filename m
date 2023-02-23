From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.xxx with Rust requires to recompile rustc
Date: Thu, 23 Feb 2023 22:48:51 +0000
Message-ID: <207435.c1442532138@nixpkgs.nixlore.dev>
In-Reply-To: <207435@nixpkgs.nixlore.dev>
References: <207435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207435#issuecomment-1442532138
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is particular annoying, because even when using `pkgsStatic.makeRustPlatform` together with fenix to get a pre-built `rustc` and `cargo`, then instead __both__ gcc and llvm are built against musl (which isn't available in the cache as well). If anyone knows how to build rust stuff with `pkgsStatic` without compiling at least on huge compiler from scratch, please enlighten us :smile:
