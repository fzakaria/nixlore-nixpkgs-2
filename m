From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Set specialisation as default
Date: Fri, 19 Nov 2021 16:07:29 +0000
Message-ID: <146641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146641
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the feature request
There should be an option to make a specific specialisation boot by default.
I've tried `boot.loader.grub.extraEntriesBeforeNixOS` option, but it ignores specialisations.

### Expected behavior
Probably `specialisation.<name>.makeDefault` option?

### Additional context
https://github.com/NixOS/nixpkgs/blob/13fad0f/nixos/modules/system/boot/loader/grub/install-grub.pl#L518
https://github.com/NixOS/nixpkgs/blob/13fad0f/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L271

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146641
