From: "nixin72" <nixin72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wally-cli hangs and makes keyboard unresponsive
Date: Fri, 29 Jan 2021 20:11:57 +0000
Message-ID: <111199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111199
X-GitHub-Login: nixin72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The wally-cli tool doesn't work. I download the new firmware from the Oryx configuration tool and try to flash it, but my keyboard just becomes unresponsive until I unplug it and plug it back in. 

**To Reproduce**
1. Install wally-cli (through either `nix-env` or in `configuration.nix`)
2. Run `wally-cli` pointing to a file from Oryx 
3. Click the reset button on the keyboard

**Expected behavior**
The wally-cli tool will prompt me to hit the reset button on my keyboard, which it does, and after hitting it, the firmware will be flashed. 

**Screenshots**
![image](https://user-images.githubusercontent.com/22285063/106322084-497a1300-6243-11eb-9844-e4f7ed95a3b5.png)

**Additional context**
This happens using wally 1.1.1 and 2.0.0 from 20.09 and unstable respectively.

**Notify maintainers**
@spacekookie @r-burns 

**Metadata**
```
❯ nix-shell -p nix-info --run "nix-info -m"                                                             ~
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.89, NixOS, 20.09.2635.f5f66148b28 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(nixin72): `"home-manager-20.09"`
 - channels(root): `"unstable-21.03pre263901.68398d2dd50, nixos-20.09.2635.f5f66148b28"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

Please let me know if there's anything I've done wrong and if this is my fault, I'm new to Nix/NixOS, so I apologize if I did something wrong and this actually works fine :confused:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111199
