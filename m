From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: 1.3.3 -> 1.3.4
Date: Wed, 03 Feb 2021 23:28:36 +0000
Message-ID: <111789.r582895284@nixpkgs.nixlore.dev>
In-Reply-To: <111789@nixpkgs.nixlore.dev>
References: <111789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111789#pullrequestreview-582895284
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111789#issuecomment-772897691)
- [ ] all depending packages build
- [x] library tested on x86_64
```bash
...ew/pr-111789]$ ./results/isync/bin/isync -h
isync 1.3.4 - mbsync wrapper: IMAP4 to maildir synchronizer
Copyright (C) 2000-2002 Michael R. Elkins <me@mutt.org>
Copyright (C) 2002-2006,2008,2010-2012 Oswald Buddenhagen <ossi@users.sf.net>
Copyright (C) 2004 Theodore Ts'o <tytso@mit.edu>
usage:
 isync [ flags ] mailbox [mailbox ...]
 [...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
