From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2022-03-31 -> 2022-04-08
Date: Mon, 11 Apr 2022 01:22:23 +0000
Message-ID: <168183.c1094447883@nixpkgs.nixlore.dev>
In-Reply-To: <168183@nixpkgs.nixlore.dev>
References: <168183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168183#issuecomment-1094447883
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-168183]$ ./results/exploitdb/bin/searchsploit Sherpa Connector Service
[i] Found (#1): /nix/store/ba9qblicfzryhlr3l5rab26b17g41kn1-exploitdb-2022-04-08/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/ba9qblicfzryhlr3l5rab26b17g41kn1-exploitdb-2022-04-08/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/ba9qblicfzryhlr3l5rab26b17g41kn1-exploitdb-2022-04-08/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/ba9qblicfzryhlr3l5rab26b17g41kn1-exploitdb-2022-04-08/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

---------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                        |  Path
---------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Sherpa Connector Service v2020.2.20328.2050 - Unquoted Service Path                                                                                                   | windows/local/50852.txt
---------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results

```

Change looks good to me
