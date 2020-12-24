From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/mpd: support passwords in separate files
Date: Thu, 24 Dec 2020 00:35:12 +0000
Message-ID: <107508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107508
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to use files containing only the mpd password without the
permissions, making it easier for other programs connecting to mpd to read the
password from the same password file.

This would for example allow https://github.com/NixOS/nixpkgs/pull/97553 to automatically specify a reasonable default for a passwordFile.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107508
base-commit: cb665178660844ed5ecfcfaee93b1f4c35b05e26
