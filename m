From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xxHash derivation should include cmake support
Date: Sat, 15 Jan 2022 08:53:19 +0000
Message-ID: <155007.c1013646106@nixpkgs.nixlore.dev>
In-Reply-To: <155007@nixpkgs.nixlore.dev>
References: <155007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155007#issuecomment-1013646106
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, installing cmake files makes sense. I'm slightly worried that `cmake` build system itself is considered unossicial by `xxHash`'es CI: https://github.com/Cyan4973/xxHash/blob/dev/.github/workflows/ci.yml#L247. Let's see if we can just install extra `.cmake` file using existing `Makefile`.
