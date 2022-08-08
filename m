From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GDB static compile
Date: Mon, 08 Aug 2022 11:13:21 +0000
Message-ID: <185598.c1207988890@nixpkgs.nixlore.dev>
In-Reply-To: <185598@nixpkgs.nixlore.dev>
References: <185598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185598#issuecomment-1207988890
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Commit message should be `pkgsStatic.gdb: fix build` or something, as described in [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes).

Of course, this is what I get for coding late, done

> > * Do we still need `"--disable-shared" "--enable-static"`? (They didn't help here anyway is what I'm asking, and inprocess trace isn't static).
> 
> These flags are added automatically by stdenv in pkgsStatic, so we should be able to remove them in this package. Please use a separate commit for that.

Done in a different commit, but this PR. Very briefly tested the binaries of both `nixpkgs#gdb` and `nixpkgs#pkgsStatic.gdb`, both run and can debug a simple `Hello world` C program.
