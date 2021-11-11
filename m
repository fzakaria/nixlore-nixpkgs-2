From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-11-09 -> 2021-11-11
Date: Thu, 11 Nov 2021 15:58:58 +0000
Message-ID: <145505.c966418945@nixpkgs.nixlore.dev>
In-Reply-To: <145505@nixpkgs.nixlore.dev>
References: <145505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145505#issuecomment-966418945
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested
```
[nix-shell:~/.cache/nixpkgs-review/pr-145505]$ ./results/exploitdb/bin/searchsploit Employee Daily Task Management System 1.0
[i] Found (#1): /nix/store/5fjw4cwlag0a1y4j9hkg494bdgnk5xv7-exploitdb-2021-11-11/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/5fjw4cwlag0a1y4j9hkg494bdgnk5xv7-exploitdb-2021-11-11/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/5fjw4cwlag0a1y4j9hkg494bdgnk5xv7-exploitdb-2021-11-11/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/5fjw4cwlag0a1y4j9hkg494bdgnk5xv7-exploitdb-2021-11-11/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
 Exploit Title                                                                                                                                              |  Path
------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
Employee Daily Task Management System 1.0 - 'Name' Stored Cross-Site Scripting (XSS)                                                                        | php/webapps/50506.txt
------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
Shellcodes: No Results
```
