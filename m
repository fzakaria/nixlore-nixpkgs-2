From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2022-08-02 -> 2022-08-04
Date: Thu, 04 Aug 2022 11:41:05 +0000
Message-ID: <185104.c1205141395@nixpkgs.nixlore.dev>
In-Reply-To: <185104@nixpkgs.nixlore.dev>
References: <185104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185104#issuecomment-1205141395
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-185104]$ ./results/exploitdb/bin/searchsploit -m windows/remote/50999.py
[i] Found (#1): /nix/store/xg25wwiqvq47q62125lcgwvsh4aw951i-exploitdb-2022-08-04/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/xg25wwiqvq47q62125lcgwvsh4aw951i-exploitdb-2022-08-04/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/xg25wwiqvq47q62125lcgwvsh4aw951i-exploitdb-2022-08-04/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/xg25wwiqvq47q62125lcgwvsh4aw951i-exploitdb-2022-08-04/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

  Exploit: Easy Chat Server 3.1 - Remote Stack Buffer Overflow (SEH)
      URL: https://www.exploit-db.com/exploits/50999
     Path: /nix/store/xg25wwiqvq47q62125lcgwvsh4aw951i-exploitdb-2022-08-04/share/exploitdb/exploits/windows/remote/50999.py
File Type: Python script, ASCII text executable

Copied to: /home/alice/.cache/nixpkgs-review/pr-185104/50999.py



[nix-shell:~/.cache/nixpkgs-review/pr-185104]$ head 50999.py
# Exploit Title: Easy Chat Server 3.1 - Remote Stack Buffer Overflow (SEH)
# Exploit Author: r00tpgp @ http://www.r00tpgp.com
# Usage: python easychat-exploit.py <victim-ip> <port>
# Spawns reverse meterpreter LHOST=192.168.0.162 LPORT=1990
# CVE: CVE-2004-2466
# Installer: http://www.echatserver.com/
# Tested on: Microsoft Windows 11 Pro x86-64 (10.0.22000 N/A Build 22000)

#!/usr/bin/python3
```
