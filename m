From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel modules vanished after updating to 21.05?
Date: Sun, 20 Jun 2021 10:46:55 +0000
Message-ID: <126967.c864534431@nixpkgs.nixlore.dev>
In-Reply-To: <126967@nixpkgs.nixlore.dev>
References: <126967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126967#issuecomment-864534431
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue persists for me:

```
builder for '/nix/store/zm0ii002q3kqmln6bhyq7spmfjx29hc6-linux-5.4.125-modules-shrunk.drv' failed with exit code 1; last 10 log lines:
    copying dependency: /nix/store/pjxpw61kmnvy10ms7f18ldh2pgfc4db6-linux-5.4.125-modules/lib/modules/5.4.125/kernel/lib/zstd/zstd_decompress.ko.xz
    copying dependency: /nix/store/pjxpw61kmnvy10ms7f18ldh2pgfc4db6-linux-5.4.125-modules/lib/modules/5.4.125/kernel/arch/x86/crypto/crc32c-intel.ko.xz
    copying dependency: /nix/store/pjxpw61kmnvy10ms7f18ldh2pgfc4db6-linux-5.4.125-modules/lib/modules/5.4.125/kernel/crypto/crc32c_generic.ko.xz
    copying dependency: /nix/store/pjxpw61kmnvy10ms7f18ldh2pgfc4db6-linux-5.4.125-modules/lib/modules/5.4.125/kernel/lib/libcrc32c.ko.xz
    copying dependency: /nix/store/pjxpw61kmnvy10ms7f18ldh2pgfc4db6-linux-5.4.125-modules/lib/modules/5.4.125/kernel/lib/raid6/raid6_pq.ko.xz
    copying dependency: /nix/store/pjxpw61kmnvy10ms7f18ldh2pgfc4db6-linux-5.4.125-modules/lib/modules/5.4.125/kernel/lib/zstd/zstd_compress.ko.xz
    copying dependency: /nix/store/pjxpw61kmnvy10ms7f18ldh2pgfc4db6-linux-5.4.125-modules/lib/modules/5.4.125/kernel/crypto/xor.ko.xz
    copying dependency: /nix/store/pjxpw61kmnvy10ms7f18ldh2pgfc4db6-linux-5.4.125-modules/lib/modules/5.4.125/kernel/fs/btrfs/btrfs.ko.xz
  root module: crc23c
  modprobe: FATAL: Module crc23c not found in directory /nix/store/pjxpw61kmnvy10ms7f18ldh2pgfc4db6-linux-5.4.125-modules/lib/modules/5.4.125
cannot build derivation '/nix/store/3k1lzxmw74xsyvcppfdn228n1xgnzfy2-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g5sgs7x09v4pljic3qw35i22q3hbrym4-initrd-linux-5.4.125.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1215x14x6c7di6n1cd6z4fn6wx5ll6bh-nixos-system-kiko-21.05pre-git.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1215x14x6c7di6n1cd6z4fn6wx5ll6bh-nixos-system-kiko-21.05pre-git.drv' failed
```

on rev `246502ae2d5ca9def252abe0ce6363a0f08382a7` of stable nixos.
