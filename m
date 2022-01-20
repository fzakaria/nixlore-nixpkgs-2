From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2022-01-14 -> 2022-01-20
Date: Thu, 20 Jan 2022 10:57:38 +0000
Message-ID: <155818.c1017368502@nixpkgs.nixlore.dev>
In-Reply-To: <155818@nixpkgs.nixlore.dev>
References: <155818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155818#issuecomment-1017368502
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-155818]$ ./results/exploitdb/bin/searchsploit uDoctorAppointment v2.1.1
[i] Found (#1): /nix/store/f82pi2flw8b0zbbgmlxl20b69mvy9v7w-exploitdb-2022-01-20/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/f82pi2flw8b0zbbgmlxl20b69mvy9v7w-exploitdb-2022-01-20/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/f82pi2flw8b0zbbgmlxl20b69mvy9v7w-exploitdb-2022-01-20/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/f82pi2flw8b0zbbgmlxl20b69mvy9v7w-exploitdb-2022-01-20/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                                                                                                                     |  Path
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
uDoctorAppointment v2.1.1 - 'Multiple' Cross Site Scripting (XSS)                                                                                                                                                                                                  | php/webapps/50676.txt
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```
Change looks good to me
