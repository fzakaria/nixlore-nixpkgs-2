From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-11-06 -> 2021-11-09
Date: Wed, 10 Nov 2021 15:22:14 +0000
Message-ID: <145367.c965384119@nixpkgs.nixlore.dev>
In-Reply-To: <145367@nixpkgs.nixlore.dev>
References: <145367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145367#issuecomment-965384119
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change looks good to me
```
[nix-shell:~/.cache/nixpkgs-review/pr-145367]$ ./results/exploitdb/bin/searchsploit zlog 1.2.15
[i] Found (#1): /nix/store/aq62zilhvzci79s27r1f9ihg6zi8736x-exploitdb-2021-11-09/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/aq62zilhvzci79s27r1f9ihg6zi8736x-exploitdb-2021-11-09/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/aq62zilhvzci79s27r1f9ihg6zi8736x-exploitdb-2021-11-09/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/aq62zilhvzci79s27r1f9ihg6zi8736x-exploitdb-2021-11-09/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
 Exploit Title                                                                                                                                              |  Path
------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
zlog 1.2.15 - Buffer Overflow                                                                                                                               | multiple/local/50504.c
------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
Shellcodes: No Results
```
