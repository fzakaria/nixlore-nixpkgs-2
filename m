From: "SichangHe" <SichangHe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: exa failed to build on macOS; problem probably with unicode-collaction
Date: Mon, 26 Sep 2022 21:12:34 +0000
Message-ID: <193092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193092
X-GitHub-Login: SichangHe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *nixpkgs.exa*

### Build log

[See this gist](https://gist.github.com/SichangHe/121842113657e54557d4f11883010c7c).

### Additional context
`rustup` installed via nix.
I tried building other packages before but was impatient to wait and cancelled it. This is the first package that I tried building until it fails.

Please let me know if additional context is needed.

### Notify maintainers
@pleshevskiy @k900

### Metadata
```shell
❯ nix-shell -p nix-info --run "nix-info -m"
these 4 paths will be fetched (1.01 MiB download, 8.12 MiB unpacked):
  /nix/store/dapx1bkvw3p7f1mb7vxh3xdz7qx4pn08-readline-8.1p2
  /nix/store/lqpvjnpl0xbbpky87k86y260788iac6q-bash-interactive-5.1-p16
  /nix/store/vwrmfx47spb7p3241pvgmbzbacvq2fic-DarwinTools-1
  /nix/store/vzmbw94qf0rhimbr5gfrk0cnd10w59fq-nix-info
copying path '/nix/store/vwrmfx47spb7p3241pvgmbzbacvq2fic-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/dapx1bkvw3p7f1mb7vxh3xdz7qx4pn08-readline-8.1p2' from 'https://cache.nixos.org'...
copying path '/nix/store/vzmbw94qf0rhimbr5gfrk0cnd10w59fq-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/lqpvjnpl0xbbpky87k86y260788iac6q-bash-interactive-5.1-p16' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193092
