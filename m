From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeek: 3.2.3 -> 3.2.4
Date: Wed, 24 Feb 2021 08:25:06 +0000
Message-ID: <114198.r597210386@nixpkgs.nixlore.dev>
In-Reply-To: <114198@nixpkgs.nixlore.dev>
References: <114198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114198#pullrequestreview-597210386
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114198#issuecomment-784896918)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114198]$ ./results/zeek/bin/zeek -h
zeek version 3.2.4
usage: ./results/zeek/bin/zeek [options] [file ...]
..ew/pr-114198]$ ./results/zeek/bin/zeek -r ~/test-dump.pcapng 
...ew/pr-114198]$ ls
build.nix  conn.log  logs  nixpkgs  packet_filter.log  report.md  results  shell.nix
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
