From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2022-01-11 -> 2022-01-14
Date: Sat, 15 Jan 2022 07:41:48 +0000
Message-ID: <155047.c1013636416@nixpkgs.nixlore.dev>
In-Reply-To: <155047@nixpkgs.nixlore.dev>
References: <155047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155047#issuecomment-1013636416
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-155047]$ ./results/exploitdb/bin/searchsploit Hospitals Patient Records Management System 1.0
[i] Found (#1): /nix/store/h0iqkw365zs9gbsa785ia9fpn06slnrc-exploitdb-2022-01-14/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/h0iqkw365zs9gbsa785ia9fpn06slnrc-exploitdb-2022-01-14/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/h0iqkw365zs9gbsa785ia9fpn06slnrc-exploitdb-2022-01-14/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/h0iqkw365zs9gbsa785ia9fpn06slnrc-exploitdb-2022-01-14/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                                                                                                                     |  Path
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Hospitals Patient Records Management System 1.0 - 'doctors' Stored Cross Site Scripting (XSS)                                                                                                                                                                      | php/webapps/50658.txt
Hospitals Patient Records Management System 1.0 - 'id' SQL Injection (Authenticated)                                                                                                                                                                               | php/webapps/50630.txt
Hospitals Patient Records Management System 1.0 - 'room_list' Stored Cross Site Scripting (XSS)                                                                                                                                                                    | php/webapps/50657.txt
Hospitals Patient Records Management System 1.0 - 'room_types' Stored Cross Site Scripting (XSS)                                                                                                                                                                   | php/webapps/50656.txt
Hospitals Patient Records Management System 1.0 - Account TakeOver                                                                                                                                                                                                 | php/webapps/50631.txt
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```

Change looks good to me
