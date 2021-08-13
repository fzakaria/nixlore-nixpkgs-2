From: "jljusten" <jljusten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] spirv-llvm-translator: 8.0.1 -> 12.0.0
Date: Fri, 13 Aug 2021 08:25:47 +0000
Message-ID: <130127.c898281314@nixpkgs.nixlore.dev>
In-Reply-To: <130127@nixpkgs.nixlore.dev>
References: <130127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130127#issuecomment-898281314
X-GitHub-Login: jljusten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrade could be useful for libclc, which as of version 12 can produce spirv (*.spv) files. Mesa is starting to make use of the spv files.

Refs:
 * https://github.com/llvm/llvm-project/commit/c37145cab12168798a603e22af6b6bf6f606b705
 * https://src.fedoraproject.org/rpms/libclc/c/cde53954336ff6e4f505950766c06d1f0728f646?branch=rawhide
 * https://gitlab.freedesktop.org/mesa/mesa/-/commit/f33b417652ceae711cc34601f51d62beec2d22f1#93dfb713e212614482b153b67399f7b70c5e0086_769_780
