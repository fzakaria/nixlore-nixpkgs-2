From: "evalgrind" <evalgrind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: regression: Blank black screen when booting into unstable ISO (minimal/plasma/gnome) after flashing with Rufus
Date: Fri, 28 Jul 2023 17:36:39 +0000
Message-ID: <245915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245915
X-GitHub-Login: evalgrind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I only get a blank black screen when booting in the latest NixOS unstable ISO from releases.nixos.org.
I've tried the plasma, gnome and minimal version and all three seem to have the same issue. I'm running this
on Dell Latitude 7300 (Touchscreen, Secure Boot, Fastboot, TPM disabled) with intel iGPU. (no nVidia).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Flash the latest unstable ISO from releases.nixos.org
2. When in Rufus, use GPT with FAT32 and flash the image to a USB drive.
3. Once booted, now you are presented with a black blank screen with no keyboard support.

### Expected behavior
Booting into the ISO without any issues.

### Additional context
I've looked into other solutions however they're mostly related to nVidia or BIOS settings issues which I do not have.
This problem becomes similar to [24501](https://github.com/NixOS/nixpkgs/issues/245101) if I use Ventoy instead of Rufus.

### Notify maintainers
@K900 (updater), @samueldr (maintainer)

### Metadata
Not applicable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245915
