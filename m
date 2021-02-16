From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpytop: 1.0.61 -> 1.0.62
Date: Tue, 16 Feb 2021 19:10:55 +0000
Message-ID: <113324.r591541775@nixpkgs.nixlore.dev>
In-Reply-To: <113324@nixpkgs.nixlore.dev>
References: <113324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113324#pullrequestreview-591541775
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/113324#issuecomment-780055909)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113324]$ ./results/bpytop/bin/bpytop -h
usage: bpytop.py [-h] [-b BOXES] [-lc] [-v] [--debug]

optional arguments:
  -h, --help            show this help message and exit
  -b BOXES, --boxes BOXES
                        which boxes to show at start, example: -b "cpu mem net proc"
  -lc, --low-color      disable truecolor, converts 24-bit colors to 256-color
  -v, --version         show version info and exit
  --debug               start with loglevel set to DEBUG overriding value set in config
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
