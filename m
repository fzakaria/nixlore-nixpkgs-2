From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFC: Declarative disk layout
Date: Tue, 10 Jan 2023 04:43:51 +0000
Message-ID: <209988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209988
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

One of the hardest parts of setting up a NixOS (or any Linux) system from scratch is setting up the disk itself. Deciding how big each partition needs to be, making sure it's UEFI compliant, whether to use LUKS inside LVM or LVM inside LUKS, remembering to set a partition bootable, etc. It would be fantastic to have a declarative way to deal with this. Features which come to mind include:

- Integrates with the GUI installer. Point the installer to a `configuration.nix` with a disk layout somewhere, and it just goes and does all the necessary setup, asking for things like passphrases where necessary.
- A tool to extract the Nix configuration from currently mounted file systems, expanding on what `nixos-generate-config` already does.
- Optionally some way to apply the relevant part of a `configuration.nix` file to a system manually, like [disko](https://github.com/nix-community/disko).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209988
