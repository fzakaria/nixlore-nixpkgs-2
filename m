From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbtscanner: 0.0.1 -> 0.0.2
Date: Sat, 26 Aug 2023 14:34:50 +0000
Message-ID: <251497.r1596904777@nixpkgs.nixlore.dev>
In-Reply-To: <251497@nixpkgs.nixlore.dev>
References: <251497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251497#pullrequestreview-1596904777
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/251497#issuecomment-1694356614)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-251497]$ ./results/nbtscanner/bin/nbtscanner 
error: The following required arguments were not provided:
    <RANGE>

USAGE:
    nbtscanner [FLAGS] <RANGE>
[...]
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
