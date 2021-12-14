From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-12-11 -> 2021-12-14
Date: Tue, 14 Dec 2021 19:36:33 +0000
Message-ID: <150737.r831953811@nixpkgs.nixlore.dev>
In-Reply-To: <150737@nixpkgs.nixlore.dev>
References: <150737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150737#pullrequestreview-831953811
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/150737#issuecomment-993914446)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-150737]$ ./results/exploitdb/bin/searchsploit netgear
[...]                                                             | hardware/webapps/35325.txt
Netgear WNR500/WNR612v3/JNR1010/JNR2010 ADSL Router - (Authenticated) Remote File Disclosure                                                              | hardware/remote/40737.sh
Netgear WPN824v3 - Unauthorized Configuration Download                                                                                                    | hardware/webapps/25969.txt
NUUO NVRmini2 / NVRsolo / Crystal Devices / NETGEAR ReadyNAS Surveillance Application - Multiple Vulnerabilities                                          | hardware/remote/40200.txt
---------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results

[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
