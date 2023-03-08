From: "duckpuppy" <duckpuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `chromium-110.0.5481.177` is not supported on `x86_64-darwin`
Date: Wed, 08 Mar 2023 16:27:11 +0000
Message-ID: <220169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220169
X-GitHub-Login: duckpuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`chromium-110.0.5481.177` is not supported on `x86_64-darwin`. I do not directly reference the chromium package in my configs, so I'm having trouble finding where any reference to that package is coming from.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Attempt to install `chromium` from nixpkgs-unstable on darwin

### Expected behavior
Package installs properly.

### Additional context
Many packages depend on chromium transitively making it hard to pin properly.

### Notify maintainers
@primeos

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.3.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(paikens): `"darwin, home-manager, nixpkgs, nur-duckpuppy, nur-gerschtli"`
 - nixpkgs: `/Users/paikens/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220169
