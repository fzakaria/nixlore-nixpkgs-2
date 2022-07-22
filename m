From: "anttisoikkeli" <anttisoikkeli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hqplayer-desktop: binary version no longer exist
Date: Fri, 22 Jul 2022 13:12:08 +0000
Message-ID: <182467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182467
X-GitHub-Login: anttisoikkeli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This refers to a version of hqplayer-desktop that doesn't exist anymore on Signalyst's servers:

https://github.com/NixOS/nixpkgs/blob/a65b5b3f5504b8b89c196aba733bdf2b0bd13c16/pkgs/applications/audio/hqplayer-desktop/default.nix#L24

The whole fc34 path has disappeared. Latest package can be found from: https://www.signalyst.eu/bins/hqplayer/fc36/

I would also check hqplayerd -package as well to make sure that both hqplayerd and hqplayer-desktop are referring to latest packages and be compatible.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182467
