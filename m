From: "zibertszn" <zibertszn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot join in any display/desktop manager
Date: Wed, 03 Aug 2022 20:39:29 +0000
Message-ID: <185051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185051
X-GitHub-Login: zibertszn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *X*
   minimal reproducable configuration.nix
 ```nix
   services.xserver = {
     enable = true;
    # ...
    displayManager = {
      sddm.enable = true;
     };
     desktopManager.plasma5.enable = true;
   }
 ```
i dont know why but when i boot into nixos i dont have graphical enviroment i have just tty.
then i'm trying ```systemctl start display-manager``` and it gives me this
![94b6fREiaM4](https://user-images.githubusercontent.com/72556979/182707272-70eae75d-93f2-4eb2-9baa-1c53e7e9b86f.jpg)
i'm also using iso image with plasma

### Build log
```
log here if short otherwise a link to a gist
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
i cant because i'm writing this issue from other os
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
i cant because i'm writing this issue from other os

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185051
