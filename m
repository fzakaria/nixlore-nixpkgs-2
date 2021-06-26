From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exploitdb: 2021-06-23 -> 2021-06-25
Date: Sat, 26 Jun 2021 06:18:47 +0000
Message-ID: <128165.r693283394@nixpkgs.nixlore.dev>
In-Reply-To: <128165@nixpkgs.nixlore.dev>
References: <128165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128165#pullrequestreview-693283394
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/128165#issuecomment-868955318)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-128165]$ ./results/exploitdb/bin/searchsploit dropbear
[...]
---------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                              |  Path
---------------------------------------------------------------------------- ---------------------------------
Dropbear / OpenSSH Server - 'MAX_UNAUTH_CLIENTS' Denial of Service          | multiple/dos/1572.pl
Dropbear SSH 0.34 - Remote Code Execution                                   | linux/remote/387.c
DropBearSSHD 2015.71 - Command Injection                                    | linux/remote/40119.md
---------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
