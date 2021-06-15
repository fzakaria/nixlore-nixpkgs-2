From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpytop: 1.0.66 -> 1.0.67
Date: Tue, 15 Jun 2021 07:25:37 +0000
Message-ID: <126883.r683647418@nixpkgs.nixlore.dev>
In-Reply-To: <126883@nixpkgs.nixlore.dev>
References: <126883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126883#pullrequestreview-683647418
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/126883#issuecomment-861252043)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-126883]$ ./results/bpytop/bin/bpytop -h
usage: bpytop.py [-h] [-b BOXES] [-lc] [-v] [--debug]

optional arguments:
  -h, --help            show this help message and exit

[...]
```

Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
