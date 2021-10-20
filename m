From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-10-16 -> 2021-10-20
Date: Wed, 20 Oct 2021 16:08:44 +0000
Message-ID: <142343.r784708014@nixpkgs.nixlore.dev>
In-Reply-To: <142343@nixpkgs.nixlore.dev>
References: <142343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142343#pullrequestreview-784708014
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me 
```
[nix-shell:~/.cache/nixpkgs-review/pr-142343]$ ./results/exploitdb/bin/searchsploit "Mitsubishi Electric & INEA SmartRTU"
[i] Found (#1): /nix/store/g6q1zfj1gzshwh7f8d85cqk0186cgp4z-exploitdb-2021-10-20/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/g6q1zfj1gzshwh7f8d85cqk0186cgp4z-exploitdb-2021-10-20/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/g6q1zfj1gzshwh7f8d85cqk0186cgp4z-exploitdb-2021-10-20/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/g6q1zfj1gzshwh7f8d85cqk0186cgp4z-exploitdb-2021-10-20/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

---------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                  |  Path
---------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Mitsubishi Electric & INEA SmartRTU - Reflected Cross-Site Scripting (XSS)                                                                                      | hardware/webapps/50423.txt
Mitsubishi Electric & INEA SmartRTU - Source Code Disclosure                                                                                                    | hardware/webapps/50422.txt
---------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
