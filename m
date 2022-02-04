From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2022-01-29 -> 2022-02-03
Date: Fri, 04 Feb 2022 10:36:41 +0000
Message-ID: <158083.c1029849632@nixpkgs.nixlore.dev>
In-Reply-To: <158083@nixpkgs.nixlore.dev>
References: <158083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158083#issuecomment-1029849632
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-158083]$ ./results/exploitdb/bin/searchsploit Mozilla Firefox 67 
[i] Found (#1): /nix/store/f9zjqhnig1x7vlfgx7hd83gjdyy7jn3z-exploitdb-2022-02-03/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/f9zjqhnig1x7vlfgx7hd83gjdyy7jn3z-exploitdb-2022-02-03/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/f9zjqhnig1x7vlfgx7hd83gjdyy7jn3z-exploitdb-2022-02-03/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/f9zjqhnig1x7vlfgx7hd83gjdyy7jn3z-exploitdb-2022-02-03/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

----------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                     |  Path
----------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Mozilla Firefox 0.x/1.x - Large History File Buffer Overflow                                                                       | multiple/dos/26762.html
Mozilla Firefox 1.5.0.1 / Camino 1.0 - Null Pointer Dereference Crash                                                              | multiple/dos/1667.html
Mozilla Firefox 1.5.0.4 - 'marquee' Denial of Service                                                                              | multiple/dos/1867.html
Mozilla Firefox 3.6.16 (Windows 7) - mChannel Object Use-After-Free                                                                | windows/remote/17672.html
Mozilla Firefox 67 - Array.pop JIT Type Confusion                                                                                  | windows/local/50691.txt
Mozilla Suite And Firefox - DOM Property Overrides Code Execution                                                                  | multiple/remote/25670.html
----------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```

Change looks good to me!
