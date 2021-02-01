From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: 3.20.5 -> 3.20.11
Date: Mon, 01 Feb 2021 12:24:17 +0000
Message-ID: <111535.r580300137@nixpkgs.nixlore.dev>
In-Reply-To: <111535@nixpkgs.nixlore.dev>
References: <111535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111535#pullrequestreview-580300137
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111535#issuecomment-770816740)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-111535]$ ./results/hplip/bin/hp-scan -h

HP Linux Imaging and Printing System (ver. 3.20.11)
Scan Utility ver. 2.2

Copyright (c) 2001-18 HP Development Company, LP
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
