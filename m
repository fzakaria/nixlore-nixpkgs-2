From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: 3.0.0 -> 4.2.0
Date: Thu, 21 Jan 2021 07:22:23 +0000
Message-ID: <110227.r573040924@nixpkgs.nixlore.dev>
In-Reply-To: <110227@nixpkgs.nixlore.dev>
References: <110227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110227#pullrequestreview-573040924
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/110227#issuecomment-764436982)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-110227-1]$ ./results/gdu/bin/gdu -h
Pretty fast disk usage analyzer written in Go.

Gdu is intended primarily for SSD disks where it can fully utilize parallel processing.
However HDDs work as well, but the performance gain is not so huge.
[...]

...ew/pr-110227-1]$ ./results/gdu/bin/gdu -v
Version:	 4.2.0
Built time:	 
Built user:	 

..ew/pr-110227-1]$ man results/gdu/share/man/man1/gdu.1.gz 
gdu(1)                                                                                                                                                                                                                                                          gdu(1)

NAME
       gdu - Pretty fast disk usage analyzer written in Go

SYNOPSIS
       gdu [directory_to_scan] [flags]
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
