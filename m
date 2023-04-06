From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] vim: 9.0.1403 -> 9.0.1441
Date: Thu, 06 Apr 2023 10:47:50 +0000
Message-ID: <224962.c1498869534@nixpkgs.nixlore.dev>
In-Reply-To: <224962@nixpkgs.nixlore.dev>
References: <224962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224962#issuecomment-1498869534
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-linux did indeed fail for the same reason.

```
/nix/store/gzqz4gzky8hw74257w1csci5jh1dngx8-binutils-2.40/bin/strip: unable to copy file '/nix/store/bwvvnhlsjkb77p7rjk5z46nr1jvwj8pp-vim-9.0.1441/bin/vim'; reason: Text file busy
installing /nix/store/bwvvnhlsjkb77p7rjk5z46nr1jvwj8pp-vim-9.0.1441/share/man/da.UTF-8/man1/vimtutor.1
make[1]: *** [Makefile:2314: installvimbin] Error 1
make[1]: *** Waiting for unfinished jobs....
