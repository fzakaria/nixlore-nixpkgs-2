From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-08-17 -> 2021-08-19
Date: Thu, 19 Aug 2021 15:36:45 +0000
Message-ID: <134785.r734169690@nixpkgs.nixlore.dev>
In-Reply-To: <134785@nixpkgs.nixlore.dev>
References: <134785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134785#pullrequestreview-734169690
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/134785#issuecomment-902015047)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-134785]$ ./results/exploitdb/bin/searchsploit pfsense
[...]                                                                                                                                                     | php/webapps/39695.txt
pfSense UTM Platform 2.0.1 - Cross-Site Scripting                                                                                                                                                                                            | freebsd/webapps/24439.txt
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
