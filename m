From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: 4.3.2 -> 4.3.3
Date: Wed, 03 Feb 2021 16:18:57 +0000
Message-ID: <111756.r582544177@nixpkgs.nixlore.dev>
In-Reply-To: <111756@nixpkgs.nixlore.dev>
References: <111756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111756#pullrequestreview-582544177
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111756#issuecomment-772630877)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-111756]$ ./results/gdu/bin/gdu -h
Pretty fast disk usage analyzer written in Go.

Gdu is intended primarily for SSD disks where it can fully utilize parallel processing.
However HDDs work as well, but the performance gain is not so huge.
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
