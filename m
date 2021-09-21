From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wasmtime: 0.21.0 -> 0.32.1
Date: Tue, 21 Sep 2021 06:56:20 +0000
Message-ID: <109571.c923693874@nixpkgs.nixlore.dev>
In-Reply-To: <109571@nixpkgs.nixlore.dev>
References: <109571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109571#issuecomment-923693874
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The futimens api it seems is only available on macos 10.13 or newer it seems.
https://github.com/ziglang/zig/issues/5023
I think removing `x86_64-darwin` from the platforms makes sense here.
The aarch64-linux failure appears to be related to some tests, perhaps we can just disable those tests ?
