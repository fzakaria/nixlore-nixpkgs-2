From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2022-01-26 -> 2022-01-29
Date: Sun, 30 Jan 2022 07:29:06 +0000
Message-ID: <157365.c1025087562@nixpkgs.nixlore.dev>
In-Reply-To: <157365@nixpkgs.nixlore.dev>
References: <157365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157365#issuecomment-1025087562
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-157365]$ ./results/exploitdb/bin/searchsploit XAMPP 7.4.3 Local Privilege Escalation
[i] Found (#1): /nix/store/ibyv54dl1sl78xrvb0kd5x3hv95iabh0-exploitdb-2022-01-29/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/ibyv54dl1sl78xrvb0kd5x3hv95iabh0-exploitdb-2022-01-29/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/ibyv54dl1sl78xrvb0kd5x3hv95iabh0-exploitdb-2022-01-29/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/ibyv54dl1sl78xrvb0kd5x3hv95iabh0-exploitdb-2022-01-29/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                                                                                                                     |  Path
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
XAMPP 7.4.3 - Local Privilege Escalation                                                                                                                                                                                                                           | windows/local/50337.ps1
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results

[nix-shell:~/.cache/nixpkgs-review/pr-157365]$ head ./results/exploitdb/share/exploitdb/exploits/windows/local/50337.ps1 
# Exploit Title: XAMPP 7.4.3 - Local Privilege Escalation
# Exploit Author: Salman Asad (@LeoBreaker1411 / deathflash1411)
# Original Author: Maximilian Barz (@S1lkys)
# Date: 27/09/2021
# Vendor Homepage: https://www.apachefriends.org
# Version: XAMPP < 7.2.29, 7.3.x < 7.3.16 & 7.4.x < 7.4.4
# Tested on: Windows 10 + XAMPP 7.3.10
# References: https://github.com/S1lkys/CVE-2020-11107

$file = "C:\xampp\xampp-control.ini"

```
