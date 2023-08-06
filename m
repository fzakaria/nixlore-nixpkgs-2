From: "sagar-chandarana" <sagar-chandarana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Specilisation Old Generation Boot Entries
Date: Sun, 06 Aug 2023 13:06:06 +0000
Message-ID: <247507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247507
X-GitHub-Login: sagar-chandarana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

NixOS specialisations are supposed to have their own entries in the Grub menu for previous generations according to the [nixos wiki page](https://nixos.wiki/wiki/Specialisation#Boot_entries). However in practice that is not the case. The older generations do not hold any boot entry for the specialisations, but only the default entry.

nixpkgs: `nixos-23.05`

## Proposal

I am not sure, whether to update the wiki to correctly mention current behavior, or whether to fix the grub module to generate entries for specialisations for older generations.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247507
