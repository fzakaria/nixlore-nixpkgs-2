From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvlc-3.0.16: fails to build on `nixpkgs-unstable`, affects KDE Plasma 5
Date: Mon, 03 Jan 2022 00:40:31 +0000
Message-ID: <153284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153284
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`libvlc` package fails to build. Breaks building `elisa` and subsequently Plasma 5 if `services.xserver.desktopManager.plasma5` is enabled.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Checkout `nixpkgs-unstable` of nixpkgs
2. Run `nix build .#libvlc`
3. Encounter an error

### Expected behavior
`libvlc` builds normally.

### Additional context
Full build log:
https://gist.github.com/azahi/fcc77da55dae5384b2360ba49fbe93a1

### Notify maintainers
@NixOS/qt-kde (Affects `elisa` and Plasma 5)
@AndersonTorres (Could be a `libcaca` issue)

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.12, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(azahi): `""`
 - nixpkgs: `/nix/store/rfv5vc72q69qb9qzp8qif35pq3a8nfbi-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153284
