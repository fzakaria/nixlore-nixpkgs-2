From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bettercap: 2.30 -> 2.30.2
Date: Fri, 19 Mar 2021 21:42:09 +0000
Message-ID: <116832.r616811382@nixpkgs.nixlore.dev>
In-Reply-To: <116832@nixpkgs.nixlore.dev>
References: <116832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116832#pullrequestreview-616811382
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116832#issuecomment-803147221)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116832]$ sudo ./results/bettercap/bin/bettercap 
bettercap v2.30.2 (built for linux amd64 with go1.16.2) [type 'help' for a list of commands]

192.168.12.0/24 > 192.168.12.7  » net.show

┌───────────────┬───────────────────┬─────────┬─────────────────────────────────┬────────┬────────┬──────────┐
│     IP ▴      │        MAC        │  Name   │             Vendor              │  Sent  │ Recvd  │   Seen   │
├───────────────┼───────────────────┼─────────┼─────────────────────────────────┼────────┼────────┼──────────┤
│ 192.168.12.7  │ 52:xx:xx:xx:xx:xx │ enp1s0  │ Realtek (UpTech? also reported) │ 0 B    │ 0 B    │ 22:36:09 │
│ 192.168.12.8  │ c4:xx:xx:xx:xx:xx │ gateway │ Belkin International Inc.       │ 2.3 kB │ 1.4 kB │ 22:36:09 │
│               │                   │         │                                 │        │        │          │
└───────────────┴───────────────────┴─────────┴─────────────────────────────────┴────────┴────────┴──────────┘

↑ 0 B / ↓ 18 kB / 186 pkts
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
