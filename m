From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cachix tests fail - report too old Nix
Date: Sun, 31 May 2020 15:51:42 +0000
Message-ID: <89255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89255
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
See e.g. https://hydra.nixos.org/build/121014543

**To Reproduce**
Running the build locally reproduces it, though I can't see any relation with the reported Nix version on my system.

Speculation: some dependency of the cachix build might have "cached" version of the nix daemon running on its builder (and succeeded)?  Maintainers will probably know much quicker than me.

**Notify maintainers**
@domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89255
