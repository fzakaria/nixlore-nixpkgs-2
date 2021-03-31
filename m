From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reaper: 6.25 -> 6.28
Date: Wed, 31 Mar 2021 07:24:07 +0000
Message-ID: <118061.c810839639@nixpkgs.nixlore.dev>
In-Reply-To: <118061@nixpkgs.nixlore.dev>
References: <118061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118061#issuecomment-810839639
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118061` run on Other x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- reaper

On the build log, I see these warnings, should these be of any concern?
```
Cleaning up destination...rmdir: failed to remove '/nix/store/r3jmpn5dsklhi16c1y1nh5czix4m8433-reaper-6.26/opt/REAPER/InstallData/Effects/ix': No such file or directory
rmdir: failed to remove '/nix/store/r3jmpn5dsklhi16c1y1nh5czix4m8433-reaper-6.26/opt/REAPER/InstallData/Data/IX_scales': No such file or directory
rmdir: failed to remove '/nix/store/r3jmpn5dsklhi16c1y1nh5czix4m8433-reaper-6.26/opt/REAPER/InstallData/Data/IX_sequences': No such file or directory
 done
Copying files... done
Writing uninstall script to /nix/store/r3jmpn5dsklhi16c1y1nh5czix4m8433-reaper-6.26/opt/REAPER/uninstall-reaper.sh
Installing desktop integration for user..../install-reaper.sh: line 527: xdg-icon-resource: not found
./install-reaper.sh: line 528: xdg-icon-resource: not found
./install-reaper.sh: line 532: xdg-icon-resource: not found
./install-reaper.sh: line 532: xdg-icon-resource: not found
./install-reaper.sh: line 532: xdg-icon-resource: not found
./install-reaper.sh: line 532: xdg-icon-resource: not found
./install-reaper.sh: line 532: xdg-icon-resource: not found
./install-reaper.sh: line 532: xdg-icon-resource: not found
./install-reaper.sh: line 535: xdg-desktop-menu: not found
./install-reaper.sh: line 601: xdg-mime: not found
./install-reaper.sh: line 607: which: not found
./install-reaper.sh: line 611: which: not found
 done
```
