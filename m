From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable Rust (rust-for-linux) in kernel builds (pkgs.linuxKernel.manualConfig)
Date: Mon, 22 May 2023 10:05:55 +0000
Message-ID: <232861.c1556932034@nixpkgs.nixlore.dev>
In-Reply-To: <232861@nixpkgs.nixlore.dev>
References: <232861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232861#issuecomment-1556932034
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we have the same `override` mechanism available that every other package has.

> Again, the kernel build is very picky about specific versions of those tools. At least for the early Rust support. Will be more relaxed in a year or so.

Is it actually? The kernel documentation says

> Newer versions may or may not work because the kernel depends on some unstable Rust features, for the moment.

Is this actually a problem in practice?  Are there any problems when using the versions of Rust and bindgen in Nixpkgs?
