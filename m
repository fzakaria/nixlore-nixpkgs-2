From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdiscover: init at 0.8.1
Date: Sun, 21 Nov 2021 19:05:20 +0000
Message-ID: <145184.r811954743@nixpkgs.nixlore.dev>
In-Reply-To: <145184@nixpkgs.nixlore.dev>
References: <145184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145184#pullrequestreview-811954743
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/145184#issuecomment-974874300)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-145184]$ sudo ./results/netdiscover/bin/netdiscover -h
Netdiscover 0.8.1 [Active/passive ARP reconnaissance tool]
Written by: Jaime Penalba <jpenalbae@gmail.com>

Usage: ./results/netdiscover/bin/netdiscover [-i device] [-r range | -l file | -p] [-m file] [-F filter] [-s time] [-c count] [-n node] [-dfPLNS]
  -i device: your network device
[...]
```
Llooks good to me..

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
