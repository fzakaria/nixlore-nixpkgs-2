From: "Nosirus" <Nosirus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vulkan-helper
Date: Thu, 21 Sep 2023 08:18:36 +0000
Message-ID: <256456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256456
X-GitHub-Login: Nosirus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When wanting to update Heroic, he asks me for vulkan-helper.
but it seems cargoSha256 is bad.

```console
error: hash mismatch in fixed-output derivation '/nix/store/5m2zc2ncrgwvsc0h0ax9429rrqn0yimh-vulkan-helper-unstable-2023-09-16-vendor.tar.gz.drv':
         specified: sha256-s5QytuNhjZQhIDJtpeAW3J4op1t4nC+xD2i7Zf5mzfw=
            got:    sha256-fgB0vlbOhzGV1Sj180GCuTGZlVpAUlBUMAfsrG2FiuA=
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256456
