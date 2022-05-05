From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmdb: fix cross compilation to mingwW64
Date: Thu, 05 May 2022 20:41:34 +0000
Message-ID: <171686.c1119026336@nixpkgs.nixlore.dev>
In-Reply-To: <171686@nixpkgs.nixlore.dev>
References: <171686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171686#issuecomment-1119026336
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any plans to upstream this patch? Diff LGTM otherwise.

I agree that upstreaming would be ideal, but I currently don't plan to do that myself, given that the `Makefile` was patched before here, the patch is rather benign, and, most importantly, I don't know what the "best practices" for Windows-compatible `Makefile`s are; e.g. msys2 seems to need a different patch to make it work: [001-mingw-build.patch](https://github.com/msys2/MINGW-packages/blob/70a930c71107f9bc887a2df6ee9a5aa0d069275c/mingw-w64-lmdb/001-mingw-build.patch)
