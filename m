From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibcLocales: disable parallelism to restore deterministic locales
Date: Sat, 29 Jul 2023 19:15:36 +0000
Message-ID: <246049.c1656843960@nixpkgs.nixlore.dev>
In-Reply-To: <246049@nixpkgs.nixlore.dev>
References: <246049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246049#issuecomment-1656843960
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building on:
- [x] `x86_64-linux`
- [x] `powerpc64le-linux`
- [x] `aarch64-linux` (cross from `x86_64-linux`)
- [x] `mips64el-linux` mixed `n32`/`64` (cross from `x86_64-linux`)
- [ ] `pkgs.tests.cross.sanity`
