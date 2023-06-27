From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.texlive.binaries: init
Date: Tue, 27 Jun 2023 19:11:53 +0000
Message-ID: <239804.c1610076369@nixpkgs.nixlore.dev>
In-Reply-To: <239804@nixpkgs.nixlore.dev>
References: <239804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239804#issuecomment-1610076369
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: Looks like this is a well-known luajit issue thas has [been fixed upstream in 2020](https://github.com/LuaJIT/LuaJIT/commit/e9af1ab). But LuaJIT has't had a release or even a beta release since then and texlive vendors an older version (probably the last beta release?).
> *sigh*

Ok, then I'll mark luajit as broken on, uhm, everything aarch64-linux?

We can try to backport the luajit fix later, or directly remove the luajit binary from bin.core.
