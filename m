From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-07-09 -> 2021-07-10
Date: Sat, 10 Jul 2021 18:29:24 +0000
Message-ID: <129867.r703520805@nixpkgs.nixlore.dev>
In-Reply-To: <129867@nixpkgs.nixlore.dev>
References: <129867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129867#pullrequestreview-703520805
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/129867#issuecomment-877682326)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-129867]$ ./results/exploitdb/bin/searchsploit netgear
[...]
[i] Found (#1): /home/fab/.cache/nixpkgs-review/pr-129867/results/exploitdb/bin/files_shellcodes.csv
[...]
NUUO NVRmini2 / NVRsolo / Crystal Devices / NETGEAR ReadyNAS Surveillance Ap | hardware/remote/40200.txt
----------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
