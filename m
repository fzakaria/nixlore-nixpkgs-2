From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: util-linuxMinimal
Date: Mon, 17 Jul 2023 16:10:40 +0000
Message-ID: <244000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244000
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build nixpkgs#util-linuxMinimal`

### Build log

Seems to compile fine, but fails later with the following error:
```
error: builder for '/nix/store/bqhqfqfblrf2fpn5b7rfizsxyy5s0dig-util-linux-minimal-2.39.drv' failed to produce output path for output 'mount' at '/nix/store/l7qkhbbfxkiamfjzvvkgndmsga6wjxr6-util-linux-minimal-2.39-mount'
```

### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.0.0, macOS 14.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `""`
 - channels(shyim): `"darwin, nixpkgs"`
 - nixpkgs: `/nix/store/3z2ddp392iwz4dm4f040p55gylzcxyfg-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244000
