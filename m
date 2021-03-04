From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: 4.6.5 -> 4.7.0
Date: Thu, 04 Mar 2021 20:42:18 +0000
Message-ID: <115095.r604540736@nixpkgs.nixlore.dev>
In-Reply-To: <115095@nixpkgs.nixlore.dev>
References: <115095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115095#pullrequestreview-604540736
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/115095#issuecomment-790926664)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-115095]$ ./results/gdu/bin/gdu -h
Pretty fast disk usage analyzer written in Go.

Gdu is intended primarily for SSD disks where it can fully utilize parallel processing.
However HDDs work as well, but the performance gain is not so huge.

Usage:
  gdu [directory_to_scan] [flags]

Flags:
  -h, --help                  help for gdu
```

Update looks good to me. UI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
