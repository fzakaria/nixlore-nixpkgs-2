From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-10-06 -> 2021-10-09
Date: Sat, 09 Oct 2021 13:50:23 +0000
Message-ID: <141098.c939300560@nixpkgs.nixlore.dev>
In-Reply-To: <141098@nixpkgs.nixlore.dev>
References: <141098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141098#issuecomment-939300560
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change looks good to me.
```
[nix-shell:~/.cache/nixpkgs-review/pr-141098]$ ./results/exploitdb/bin/searchsploit Cmder Console Emulator
[i] Found (#1): /nix/store/89cbfiphd7wqv8kj6a1ygnarrmb37v1j-exploitdb-2021-10-09/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/89cbfiphd7wqv8kj6a1ygnarrmb37v1j-exploitdb-2021-10-09/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/89cbfiphd7wqv8kj6a1ygnarrmb37v1j-exploitdb-2021-10-09/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/89cbfiphd7wqv8kj6a1ygnarrmb37v1j-exploitdb-2021-10-09/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                                                                              |  Path
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Cmder Console Emulator 1.3.18 - 'Cmder.exe' Denial-of-Service (PoC)                                                                                                                                                         | windows/local/50401.txt
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```
