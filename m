From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] glibcCross: use a libgcc built separately from gcc
Date: Mon, 14 Aug 2023 22:05:34 +0000
Message-ID: <247900.c1678140256@nixpkgs.nixlore.dev>
In-Reply-To: <247900@nixpkgs.nixlore.dev>
References: <247900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247900#issuecomment-1678140256
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [36909cf](https://github.com/NixOS/nixpkgs/commit/36909cfb3d0e67e3795ec5bfc512032325317c5b) and [1fea173](https://github.com/NixOS/nixpkgs/commit/1fea17366181b22832378d0a537721dc4c1e4369) fail with `infinite recursion encountered`

I've squashed these two commits into the commit after them.

I originally separated them in order to try to change only one package per commit, but unfortunately that creates non-evaluable commits in the history which -- as you noticed -- is a pain when `git bisect`ing.
