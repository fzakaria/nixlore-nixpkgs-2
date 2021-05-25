From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exploitdb: init at 2021-05-22
Date: Tue, 25 May 2021 18:38:20 +0000
Message-ID: <124209.r668224371@nixpkgs.nixlore.dev>
In-Reply-To: <124209@nixpkgs.nixlore.dev>
References: <124209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124209#pullrequestreview-668224371
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124209#issuecomment-848112525)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-124209-1]$ ./results/exploitdb/bin/searchsploit -e pi3web
[...]
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                                                                             |  Path
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
John Roy Pi3Web 1.0.1 - Buffer Overflow                                                                                                                                                                                    | windows/dos/20634.txt
John Roy Pi3Web 2.0 For Windows - Remote Buffer Overflow                                                                                                                                                                   | windows/remote/21225.c
Pi3Web 2.0.1 - Denial of Service (PoC)                                                                                                                                                                                     | windows/dos/22.c
Pi3Web 2.0.1 - GET Denial of Service                                                                                                                                                                                       | windows/dos/22587.c
Pi3Web 2.0.2 - SortName Buffer Overflow                                                                                                                                                                                    | windows/dos/22718.c
Pi3Web 2.0.3 - 'ISAPI' Remote Denial of Service                                                                                                                                                                            | windows/dos/7109.txt
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
[...]           
```
