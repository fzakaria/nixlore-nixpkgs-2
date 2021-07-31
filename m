From: "yaymukund" <yaymukund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: 2021-07-12 -> 2021-07-26
Date: Sat, 31 Jul 2021 22:10:20 +0000
Message-ID: <131502.c890409488@nixpkgs.nixlore.dev>
In-Reply-To: <131502@nixpkgs.nixlore.dev>
References: <131502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131502#issuecomment-890409488
X-GitHub-Login: yaymukund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing 'proc_macro server crashed' errors due to (I think) the version mismatch with the rest of my toolchain (I presently use rustup to install it). I believe this update may fix it.

I briefly tried to debug this. It appears that vsce is an optional dependency that gets skipped?

> `[K[?25h[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35moptional[0m SKIPPING OPTIONAL DEPENDENCY: vsce@^1.95.1 (node_modules/vsce):`

That output sure is strange though.
