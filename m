From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/qemu-vm: add option "restrictNetwork"
Date: Tue, 08 Nov 2022 16:59:06 +0000
Message-ID: <200225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200225
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds an option to the qemu virtualisation module to isolate the
guest's from the host's and outside networks.

This is particularly useful for development sandboxes for example.

The option is disabled by default to preserve the current behaviour.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/200225
base-commit: 6b572437c0fbf95a9f29581dd2d97008b126a95c
