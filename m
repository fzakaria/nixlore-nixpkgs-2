From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaposix fails to build: required symbol 'socket' not found in any of libc, libsocket
Date: Wed, 16 Sep 2020 07:14:44 +0000
Message-ID: <97535.c693221015@nixpkgs.nixlore.dev>
In-Reply-To: <97535@nixpkgs.nixlore.dev>
References: <97535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97535#issuecomment-693221015
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was among regressions in a list I've seen... and the problematic commit is reverted in `master..staging`, so perhaps that was the trigger: https://github.com/NixOS/nixpkgs/pull/93560#issuecomment-688440559
