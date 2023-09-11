From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: fix dynamic linker for powerpc64 big-endian
Date: Mon, 11 Sep 2023 16:31:15 +0000
Message-ID: <247682.r1620400680@nixpkgs.nixlore.dev>
In-Reply-To: <247682@nixpkgs.nixlore.dev>
References: <247682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247682#pullrequestreview-1620400680
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested by cross-compiling `hello` for `powerpc64-unknown-linux-gnuabielfv1` & `powerpc64-unknown-linux-gnuabielfv2`, copying the closures to my `powerpc64-linux` machine and executing both there: Works fine.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
