From: "Industrial" <Industrial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris Battle.net Install fails due to `curl`.
Date: Fri, 03 Mar 2023 14:23:16 +0000
Message-ID: <214375.c1453606406@nixpkgs.nixlore.dev>
In-Reply-To: <214375@nixpkgs.nixlore.dev>
References: <214375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214375#issuecomment-1453606406
X-GitHub-Login: Industrial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhogenson When I do that I get this:

```
lutris-wrapper: /run/current-system/sw/bin/winetricks
Started initial process 756212 from /run/current-system/sw/bin/winetricks --unattended arial
Start monitoring process.
------------------------------------------------------
warning: You are running winetricks-20220411, latest upstream is winetricks-20230212!
------------------------------------------------------
------------------------------------------------------
warning: You should update using your distribution's package manager, --self-update, or manually.
------------------------------------------------------
------------------------------------------------------
warning: Your version of wine  is no longer supported upstream. You should upgrade to 5.x
------------------------------------------------------
Executing mkdir -p /home/tom/Games
ls: cannot access '/home/tom/Games/battlenet/drive_c': No such file or directory
grep: /home/tom/Games/battlenet/*.reg: No such file or directory
------------------------------------------------------
WINEPREFIX INFO:
Drive C: 

Registry info:
/home/tom/Games/battlenet/*.reg:
------------------------------------------------------
------------------------------------------------------
warning: /home/tom/.local/share/lutris/runners/wine/lutris-GE-Proton7-35-x86_64/bin/wine cmd.exe /c echo '%AppData%' returned empty string, error message "/run/current-system/sw/bin/winetricks: line 3508: /home/tom/.local/share/lutris/runners/wine/lutris-GE-Proton7-35-x86_64/bin/wine: cannot execute: required file not found" 
------------------------------------------------------
Monitored process exited.
Initial process has exited (return code: 256)
All processes have quit
Exit with return code 256
```

If I want to use your code change, how do I do that? I made a local clone of the nixpkgs repo.
