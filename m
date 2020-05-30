From: "volb" <volb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?NixOS_can=E2=80=99t_be_installed_on_MBR+UEFI_system?=
Date: Sat, 30 May 2020 03:44:01 +0000
Message-ID: <89197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89197
X-GitHub-Login: volb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
NixOS does not install on MBR+UEFI systems with default instructions (or any I’ve found).

**To Reproduce**
Steps to reproduce the behavior:

I have a laptop with Windows 10 and until recently it also had a Fedora dual boot with an ext4 /boot partition. I deleted Fedora and the /boot partition and nixos-install complains whether I follow the GPT/UEFI instructions or the MBR/BIOS instructions. Either it complains that I don’t have GPT (which I cannot switch to without wiping my computer) or it can’t find /boot (which I am not supposed to have according to the MBR instructions).

**Expected behavior**
It should not complain about a /boot partition if I do not need one.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89197
