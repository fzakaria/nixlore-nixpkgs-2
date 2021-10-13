From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-10-09 -> 2021-10-13
Date: Wed, 13 Oct 2021 09:35:58 +0000
Message-ID: <141472.r778330344@nixpkgs.nixlore.dev>
In-Reply-To: <141472@nixpkgs.nixlore.dev>
References: <141472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141472#pullrequestreview-778330344
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good to me.
```
[nix-shell:~/.cache/nixpkgs-review/pr-141472-1]$ ./results/exploitdb/share/exploitdb/searchsploit Phpwcms
[i] Found (#1): /home/alice/.cache/nixpkgs-review/pr-141472-1/results/exploitdb/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/home/alice/.cache/nixpkgs-review/pr-141472-1/results/exploitdb/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /home/alice/.cache/nixpkgs-review/pr-141472-1/results/exploitdb/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/home/alice/.cache/nixpkgs-review/pr-141472-1/results/exploitdb/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                                                                                                                     |  Path
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
PHPWCMS 1.1-RC4 - 'spaw' Remote File Inclusion                                                                                                                                                                                                                     | php/webapps/2163.txt
PHPWCMS 1.2.5 -DEV - 'imgdir' Traversal Arbitrary File Access                                                                                                                                                                                                      | php/webapps/26513.txt
PHPWCMS 1.2.5 -DEV - 'login.php?form_lang' Traversal Arbitrary File Access                                                                                                                                                                                         | php/webapps/26512.txt
PHPWCMS 1.2.5 -DEV - Multiple Cross-Site Scripting Vulnerabilities                                                                                                                                                                                                 | php/webapps/26514.txt
PHPWCMS 1.2.6 - Cookie: wcs_user_lang Local File Inclusion                                                                                                                                                                                                         | php/webapps/2758.php
PHPWCMS 1.4.5 - 'PHPwcms.php' Cross-Site Scripting                                                                                                                                                                                                                 | php/webapps/34322.txt
PHPWCMS 1.4.5 r398 - Cross-Site Request Forgery                                                                                                                                                                                                                    | php/webapps/13960.html
PHPWCMS 1.5.4.6 - 'preg_replace' Multiple Vulnerabilities                                                                                                                                                                                                          | php/webapps/23448.php
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
