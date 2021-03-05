From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeek: use caf from nixpkgs
Date: Fri, 05 Mar 2021 19:43:51 +0000
Message-ID: <115192.r605546130@nixpkgs.nixlore.dev>
In-Reply-To: <115192@nixpkgs.nixlore.dev>
References: <115192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115192#pullrequestreview-605546130
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/115192#issuecomment-791638274)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-115192]$ ./results/zeek/bin/zeek -r ~/test.pcapng 
...ew/pr-115192]$ ls
build.nix  conn.log  dhcp.log  dns.log  logs  nixpkgs  packet_filter.log  report.md  results  shell.nix
[...]
```

Core functionality of `zeek` is working. Can't really test the Broker feature.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
