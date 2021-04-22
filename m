From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bettercap: 2.30.2 -> 2.31.0
Date: Thu, 22 Apr 2021 09:07:26 +0000
Message-ID: <120150.r641957684@nixpkgs.nixlore.dev>
In-Reply-To: <120150@nixpkgs.nixlore.dev>
References: <120150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120150#pullrequestreview-641957684
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/120150#issuecomment-824669522)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-120150]$ sudo ./results/bettercap/bin/bettercap 
bettercap v2.31.0 (built for linux amd64 with go1.16.3) [type 'help' for a list of commands]

192.168.1.0/24 > 192.168.1.197  » [11:03:46] [sys.log] [inf] gateway monitor started ...
192.168.1.0/24 > 192.168.1.197  » caplets.update
[11:05:09] [sys.log] [inf] caplets creating caplets install path /usr/local/share/bettercap/ ...
[11:05:09] [sys.log] [inf] caplets downloading caplets from https://github.com/bettercap/caplets/archive/master.zip ...
[11:05:10] [sys.log] [inf] caplets installing caplets to /usr/local/share/bettercap/caplets ...
192.168.1.0/24 > 192.168.1.197  » net.show

┌───────────────┬───────────────────┬─────────┬─────────────────────────────────┬────────┬────────┬──────────┐
│     IP ▴      │        MAC        │  Name   │             Vendor              │  Sent  │ Recvd  │   Seen   │
├───────────────┼───────────────────┼─────────┼─────────────────────────────────┼────────┼────────┼──────────┤
│ 192.168.1. 2  │ 52:54:54:54:54:54 │ enp1s0  │ Realtek (UpTech? also reported) │ 0 B    │ 0 B    │ 11:03:46 │
│ 192.168.1.1   │ cd:cd:cd:cd:cd:cd │ gateway │ Belkin International Inc.       │ 4.6 kB │ 2.0 kB │ 11:03:46 │
│               │                   │         │                                 │        │        │          │
└───────────────┴───────────────────┴─────────┴─────────────────────────────────┴────────┴────────┴──────────┘

↑ 0 B / ↓ 87 kB / 451 pkts                            
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
