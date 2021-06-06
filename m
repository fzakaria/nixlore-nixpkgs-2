From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-06-03 -> 2021-06-05
Date: Sun, 06 Jun 2021 08:19:37 +0000
Message-ID: <125914.r676839940@nixpkgs.nixlore.dev>
In-Reply-To: <125914@nixpkgs.nixlore.dev>
References: <125914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125914#pullrequestreview-676839940
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/125914#issuecomment-855359323)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-125914]$ ./results/exploitdb/bin/searchsploit opnsense
[...]
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                                                                                                             |  Path
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
OPNsense < 19.1.1 - Cross-Site Scripting                                                                                                                                                                                                                   | php/webapps/46351.txt
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
