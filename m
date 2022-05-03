From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calamares Installer: Add tests
Date: Tue, 03 May 2022 17:36:33 +0000
Message-ID: <171421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171421
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It would be good to have nixosTests for common installs. So it clicks through the installer and does a minimal install. Check out the existing tests https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/installer.nix

maybe we should even install a gnome desktop and see if it boots without issues

in best case we don't have to do manual testing or just start the test job and wait

we might not need to test install with every desktop, but we could create a dedicated test for every desktop

@vlinkz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171421
