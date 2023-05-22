From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable Rust (rust-for-linux) in kernel builds (pkgs.linuxKernel.manualConfig)
Date: Mon, 22 May 2023 09:36:01 +0000
Message-ID: <232861.c1556886061@nixpkgs.nixlore.dev>
In-Reply-To: <232861@nixpkgs.nixlore.dev>
References: <232861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232861#issuecomment-1556886061
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How will it then be possible to pass in very specific versions of rustc and rust-bindgen except for using an nixpkgs overlay?

Again, the kernel build is very picky about specific versions of those tools. At least for the early Rust support. Will be more relaxed in a year or so.
