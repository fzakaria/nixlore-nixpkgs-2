From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/activation-script: make scripts well-typed
Date: Mon, 26 Oct 2020 12:41:11 +0000
Message-ID: <101755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101755
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The current type of `system.activationScripts` doesn't allow to manipulate the dependencies or appending lines to a script.

###### Things done

- [x] Test basic activation scripts work as before
- [x] Run base system tests
  - boot
  - installer.simple
  - installer.simpleUefi
  - installer.simpleUefiSystemdBoot
  - mutableUsers
  - networking.scripted
  - networking.systemd
- [x] Run test for modules using activationScripts
  - incron
  - systemd-timesyncd
  - yggdrasil
  - nextcloud
  - transmission
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101755
base-commit: eaa1f5737b120be2ec6095b7c7841887017441a6
