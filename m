From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-09-14 -> 2021-09-17
Date: Fri, 17 Sep 2021 07:13:42 +0000
Message-ID: <138232.r757135631@nixpkgs.nixlore.dev>
In-Reply-To: <138232@nixpkgs.nixlore.dev>
References: <138232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138232#pullrequestreview-757135631
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/138232#issuecomment-921555806)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-138232]$ ./results/exploitdb/bin/searchsploit nfs
----------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                               |  Path
----------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Apple Mac OSX (Lion) Kernel xnu-1699.32.7 except xnu-1699.24.8 NFS Mount - Local Privilege Escalation                        | osx/local/32813.c
[...]
rpc.pcnfsd - Remote Format String                                                                                            | aix/remote/14407.c
SSC DiskAccess NFS Client - 'DAPCNFSD.dll' Remote Stack Buffer Overflow                                                      | windows/remote/29538.c
----------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
