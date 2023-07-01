From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spyre: 1.2.4 -> 1.2.5
Date: Sat, 01 Jul 2023 10:48:17 +0000
Message-ID: <240882.r1508552695@nixpkgs.nixlore.dev>
In-Reply-To: <240882@nixpkgs.nixlore.dev>
References: <240882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240882#pullrequestreview-1508552695
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/240882#issuecomment-1615836658)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-240882-1]$ ./results/spyre/bin/spyre -h
Usage of ./results/spyre/bin/spyre:
      --high-priority         run at high priority instead of giving up CPU and I/O resources to other processes
  -l, --loglevel loglevel     loglevel (default info)
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
