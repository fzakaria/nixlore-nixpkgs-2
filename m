From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: 4.11.2 -> 5.0.0
Date: Sun, 23 May 2021 10:54:10 +0000
Message-ID: <124123.r666254386@nixpkgs.nixlore.dev>
In-Reply-To: <124123@nixpkgs.nixlore.dev>
References: <124123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124123#pullrequestreview-666254386
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124123#issuecomment-846542903)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-124123]$ ./results/gdu/bin/gdu -h
Pretty fast disk usage analyzer written in Go.

Gdu is intended primarily for SSD disks where it can fully utilize parallel processing.
However HDDs work as well, but the performance gain is not so huge.
[...]           
```

Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
