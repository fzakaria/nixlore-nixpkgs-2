From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: 1.3.4 -> 1.4.0
Date: Thu, 04 Feb 2021 13:07:52 +0000
Message-ID: <111907.r583371552@nixpkgs.nixlore.dev>
In-Reply-To: <111907@nixpkgs.nixlore.dev>
References: <111907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111907#pullrequestreview-583371552
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`isync` wrapper was [removed](https://sourceforge.net/p/isync/isync/ci/master/tree/NEWS).

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111907#issuecomment-773287002)
- [ ] all depending packages build
- [x] library tested on x86_64
```bash
...ew/pr-111907]$ ./results/isync/bin/mbsync -h
isync 1.4.0 - mailbox synchronizer
Copyright (C) 2000-2002 Michael R. Elkins <me@mutt.org>
Copyright (C) 2002-2006,2008,2010-2017 Oswald Buddenhagen <ossi@users.sf.net>
Copyright (C) 2004 Theodore Ts'o <tytso@mit.edu>
usage:
 mbsync [flags] {{channel[:box,...]|group} ...|-a}
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
