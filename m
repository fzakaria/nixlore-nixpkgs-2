From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutdown: Protect system from make-initrd-ng
Date: Sun, 01 Jan 2023 20:16:08 +0000
Message-ID: <185085.c1368526857@nixpkgs.nixlore.dev>
In-Reply-To: <185085@nixpkgs.nixlore.dev>
References: <185085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185085#issuecomment-1368526857
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxalica Point of clarification: You're not cross-compiling `rustc`, you're building a cross-capable `rustc`. Realistically, nixpkgs needs to figure out how to use the same rustc build for every target, because it's very much designed to be able to do that.

Are there any other distros making use of `/run/initramfs/shutdown`? It'd be good to know how and when others generate the shutdown ramfs.
