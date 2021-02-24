From: "tmountain" <tmountain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] uboot: add ATF for ubootNanoPCT4
Date: Wed, 24 Feb 2021 22:53:22 +0000
Message-ID: <114293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114293
X-GitHub-Login: tmountain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

After an additional test of the NanoPC-T4 uboot merge into master (for integration into nixos-aarch64-images), it has become apparent that it does not work without setting BL31.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
- [X] Tested execution of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114293
base-commit: ca6fafaf236ce1a827c0c3e9ef3d4dfe8428616c
