From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2022-07-27 -> 2022-08-02
Date: Tue, 02 Aug 2022 14:50:14 +0000
Message-ID: <184808.c1202737686@nixpkgs.nixlore.dev>
In-Reply-To: <184808@nixpkgs.nixlore.dev>
References: <184808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184808#issuecomment-1202737686
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-184808]$ ./results/exploitdb/bin/searchsploit OctoBot WebInterface 0.4.3
[i] Found (#1): /nix/store/p6l5immakhqld0rl9fnfynzixxhrpd4i-exploitdb-2022-08-02/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/p6l5immakhqld0rl9fnfynzixxhrpd4i-exploitdb-2022-08-02/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/p6l5immakhqld0rl9fnfynzixxhrpd4i-exploitdb-2022-08-02/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/p6l5immakhqld0rl9fnfynzixxhrpd4i-exploitdb-2022-08-02/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

---------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                      |  Path
---------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
OctoBot WebInterface 0.4.3 - Remote Code Execution (RCE)                                                                                            | multiple/webapps/50979.py
---------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```
looks good to me
