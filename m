From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?NixOS_doesn=E2=80=99t_boot:_symbol_grub=5Fis=5Fshim=5Flock=5Fen?= =?utf-8?q?abled_not_found?=
Date: Wed, 12 Jul 2023 08:54:00 +0000
Message-ID: <243026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243026
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Hi, my nixos refuses to boot, fails with error: symbol grub_is_shim_lock_enabled not found. NixOS is 23.11…

### Steps To Reproduce

https://git.sr.ht/~mangoiv/dotfiles/tree/78c76199650aac59014cc91d6a6c56177c6af52e

### Expected behavior

nixos boots

### Additional context

Seems like a bug introduced by very recent changes in grub:

https://forum.endeavouros.com/t/latest-grub-bricked-my-system-grub-is-shim-lock-enabled-not-found/42879

I think downgrading grub for the time being might be an okay solution

### Notify maintainers

### Metadata

n/a - see flake lock for hashes. Should be as recent as 23/07/11

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243026
