From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-10-23 -> 2021-10-30
Date: Sat, 30 Oct 2021 23:54:29 +0000
Message-ID: <143854.r793648445@nixpkgs.nixlore.dev>
In-Reply-To: <143854@nixpkgs.nixlore.dev>
References: <143854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143854#pullrequestreview-793648445
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good to me.
```
[nix-shell:~/.cache/nixpkgs-review/pr-143854]$ ./results/exploitdb/bin/searchsploit Product Key Explorer 4.2.7
[i] Found (#1): /nix/store/22w8kk6n57blcgn4wdypp12x473rba7c-exploitdb-2021-10-30/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/22w8kk6n57blcgn4wdypp12x473rba7c-exploitdb-2021-10-30/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/22w8kk6n57blcgn4wdypp12x473rba7c-exploitdb-2021-10-30/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/22w8kk6n57blcgn4wdypp12x473rba7c-exploitdb-2021-10-30/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

----------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                     |  Path
----------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Product Key Explorer 4.2.7 - 'multiple' Denial of Service (PoC)                                                                    | windows/dos/49590.py
----------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
