From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.keymap.qwertz fails on aarch64-linux
Date: Wed, 24 Nov 2021 20:16:59 +0000
Message-ID: <147294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147294
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.keymap.qwertz.aarch64-linux/all
- https://hydra.nixos.org/job/nixos/release-21.11/nixos.tests.keymap.qwertz.aarch64-linux

In combination with 21.11 adding it to the `tested` job, this prevents `nixos-21.11` channel.

_The keymap tests don't have any maintainers.  That's quite an issue for channel-blocking jobs, I think._

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147294
