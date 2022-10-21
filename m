From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2022-10-07 -> 2022-10-18
Date: Fri, 21 Oct 2022 15:40:27 +0000
Message-ID: <197050.c1287137011@nixpkgs.nixlore.dev>
In-Reply-To: <197050@nixpkgs.nixlore.dev>
References: <197050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197050#issuecomment-1287137011
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-197050-1]$ ./results/exploitdb/bin/searchsploit Wordpress Plugin ImageMagick-Engine 1.7.4
[i] Found (#1): /nix/store/f3fjn8k5y5pw4vnsxr8fg58i3q49qs0j-exploitdb-2022-10-18/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/f3fjn8k5y5pw4vnsxr8fg58i3q49qs0j-exploitdb-2022-10-18/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/f3fjn8k5y5pw4vnsxr8fg58i3q49qs0j-exploitdb-2022-10-18/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/f3fjn8k5y5pw4vnsxr8fg58i3q49qs0j-exploitdb-2022-10-18/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

----------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                         |  Path
----------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Wordpress Plugin ImageMagick-Engine 1.7.4 - Remote Code Execution (RCE) (Authenticated)                                                                                | php/webapps/51025.txt
----------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```
looks good to me.
