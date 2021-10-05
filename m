From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: clean up bin directory
Date: Tue, 05 Oct 2021 01:40:42 +0000
Message-ID: <140442.c933989418@nixpkgs.nixlore.dev>
In-Reply-To: <140442@nixpkgs.nixlore.dev>
References: <140442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140442#issuecomment-933989418
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change looks good to me

Tested on x86_64-linux
```
[nix-shell:~/.cache/nixpkgs-review/pr-140442-1]$ ./results/exploitdb/bin/searchsploit Exam Form Submission System 1.0
[i] Found (#1): /nix/store/18nh7kv9zfja7p14nvf3afv2pigi345v-exploitdb-2021-10-02/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/18nh7kv9zfja7p14nvf3afv2pigi345v-exploitdb-2021-10-02/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/18nh7kv9zfja7p14nvf3afv2pigi345v-exploitdb-2021-10-02/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/18nh7kv9zfja7p14nvf3afv2pigi345v-exploitdb-2021-10-02/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                                                                                                                     |  Path
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Exam Form Submission System 1.0 - SQL Injection Authentication Bypass                                                                                                                                                                                              | php/webapps/50360.txt
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results

```
