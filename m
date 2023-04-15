From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook does not understand dlopen()
Date: Sat, 15 Apr 2023 18:19:51 +0000
Message-ID: <225963.c1509920584@nixpkgs.nixlore.dev>
In-Reply-To: <225963@nixpkgs.nixlore.dev>
References: <225963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225963#issuecomment-1509920584
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There have certainly been more cases than two. I pushed 3 myself: [dee4320](https://github.com/NixOS/nixpkgs/commit/dee43206d8f519882f86cafdd7a3f268e36b2d6b) [ab1cc58](https://github.com/NixOS/nixpkgs/commit/ab1cc58b5cf895065d7e487e90a371a94e7f7870) [d0bb9ed](https://github.com/NixOS/nixpkgs/commit/d0bb9ed674a258ef8bd6a787d8d1ad0f2164cfdd)

Please CC me on stuff like this (after merging if you like).

- d0bb9ed674a258ef8bd6a787d8d1ad0f2164cfdd `rocm-thunk: hack-fix failing to find libgcc_s.so`

Is this a `patchelf` problem?  I don't see a `sourceProvenance` line for `rocm-thunk`.

- ab1cc58b5cf895065d7e487e90a371a94e7f7870 `pulumi-bin: fixup build (missing libgcc_s.so)`

Looks like it.

- dee43206d8f519882f86cafdd7a3f268e36b2d6b `pypy*: fixup build`

Looks like it.
