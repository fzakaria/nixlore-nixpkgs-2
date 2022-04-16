From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] graalvmXX-ee: remove; graalvmXX-ce: remove Ruby/Python/WASM support
Date: Sat, 16 Apr 2022 10:24:09 +0000
Message-ID: <168816.c1100631203@nixpkgs.nixlore.dev>
In-Reply-To: <168816@nixpkgs.nixlore.dev>
References: <168816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168816#issuecomment-1100631203
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that `graalvm17-ce` is working fine with Native Image in aarch64-linux, so it seems ready to merge.

Nice that we got to remove most of those TODOs from the code (ok, some of them is not because they're fixed but just because we are not building Ruby/Python/WASM anymore). The code seems in a much better state now.
