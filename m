From: "ihipop" <ihipop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Yakuake was unable to load the Konsole component. A Konsole installation is required to use Yakuake.
Date: Fri, 26 Feb 2021 05:16:07 +0000
Message-ID: <114433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114433
X-GitHub-Login: ihipop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Konsole install via nix-env ,but Yakuake still say: 
`Yakuake was unable to load the Konsole component. A Konsole installation is required to use Yakuake.`

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env --install yakuake`
2. `~/.nix-profile/bin/yakuake` 
3. PRESS `yakuake`  hotkey

**Expected behavior**
`yakuake` run normally

**Screenshots**
![截图录屏_yakuake_20210226125705](https://user-images.githubusercontent.com/423077/109257900-1fad0f80-7834-11eb-9f67-daa816442ec4.png)

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@FRidh 

**Metadata**
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.70-amd64-desktop, Deepin, 20.1`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(ihipop): `"nixpkgs"`
 - nixpkgs: `/home/ihipop/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# https://github.com/NixOS/nixpkgs/blob/92cc194/pkgs/applications/kde/yakuake.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114433
