From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nim: fix dynamic library loading, wrap for cross-compilation
Date: Mon, 24 Aug 2020 11:09:18 +0000
Message-ID: <95692.c679063339@nixpkgs.nixlore.dev>
In-Reply-To: <95692@nixpkgs.nixlore.dev>
References: <95692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95692#issuecomment-679063339
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For cross a test could be added that uses a qemu emulator.

Unfortunately I only found two packages in the tree to cross-compile, one has a dependency that is broken for cross-compiles and the other is quite expensive to build. I've used this method to cross-compile Nim from Linux to Genode so I *think* it should work, and if it doesn't I'll fix it eventually.
