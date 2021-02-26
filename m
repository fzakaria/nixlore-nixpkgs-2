From: "Alderaeney" <Alderaeney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spanish hunspell dictionaries mark every word as wrong in libreoffice
Date: Fri, 26 Feb 2021 16:53:02 +0000
Message-ID: <114480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114480
X-GitHub-Login: Alderaeney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to use spell checking on libreoffice, every word appears as wrong because it appears that the dictionary is empty as no "correct" word is suggested.
Installing the spanish spellchecking extension from the libreoffice extensions page works as expected, so this has to be either this dictionary being old and unsupported by libreoffice or some packaging issues, I've noticed that the version NixOS has in their repos is the 2.2, but the current upstream version is 2.6, maybe updating it will do the trick, if someone can point me how to test this changes I would be pleased to test this and make a pull request if I get it working.

### Steps to reproduce
- Install hunspellDicts.es_ES
- Open Libreoffice and type any spanish word
- It will mark every word as wrong

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.0, NixOS, 21.05pre272380.f6b5bfdb470 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114480
