From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install: support installing a minimal base, then nixos-enter and complete the full install
Date: Tue, 23 Feb 2021 22:45:36 +0000
Message-ID: <114182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114182
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Here's the scenario:

1. I have a large SD card.
2. I have a RPi with a small amount of RAM.
3. I have booted the install media on the RPi.

Now, I already have a full, baked system ready to install with `nixos-install --system`. However, if I do this, `nix` is going to download that entire closure into RAM and then try to install it.

While iterating, I've constructed a script that, instead, does a normal install, then nixos-enters, then acquires the closure, and activates it inside the chroot.

It would be cool to see this supported by `nixos-install` natively. If there's interest in this, I could try tackling it. Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114182
