From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing NixOS on a Hetzner RX-line
Date: Thu, 21 Jul 2022 21:18:17 +0000
Message-ID: <182380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182380
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hetzner have a nice new affordable `aarch64-linux` machine as described here: https://www.hetzner.com/news/07-22-rx-line/. It's based on an Ampere Altra Q80-30 SoC.

I've successfully booted a `kexec` tarball from @cleverca22's `nix-tests` repo. The `dmesg` output is here:

https://gist.github.com/dhess/95bd61041bd84003636b900517ab63e0

It's not clear to me how to proceed with the NVMe partitioning and bootloader configuration. Does anyone have experience installing NixOS on this SoC?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182380
