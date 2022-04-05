From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gef: add missing dependency
Date: Tue, 05 Apr 2022 08:18:07 +0000
Message-ID: <167014.r931457040@nixpkgs.nixlore.dev>
In-Reply-To: <167014@nixpkgs.nixlore.dev>
References: <167014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167014#pullrequestreview-931457040
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/167014#issuecomment-1088403810)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-167014]$ ./results/gef/bin/gef git
Reading symbols from git...
(No debugging symbols found in git)
GEF for linux ready, type `gef' to start, `gef config' to configure
96 commands loaded for GDB 11.2 using Python engine 3.9
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
