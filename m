From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unzip fails to unpack bigger zips
Date: Fri, 15 Jul 2022 07:22:26 +0000
Message-ID: <181572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181572
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It looks like that nixpkgs is also effected by the same bug here. https://gitlab.alpinelinux.org/alpine/aports/-/issues/11986
When you unpack, sometimes some big zips it extracts the file content as symlink.

I am on Mac, with the native unzip it works

### Steps To Reproduce
See https://gitlab.alpinelinux.org/alpine/aports/-/issues/11986

### Expected behavior
It works

### Screenshots

### Additional context

### Notify maintainers

### Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.0.0, macOS 13.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"darwin, home-manager, nix-darwin-modules, nixpkgs"`
 - channels(shyim): `"darwin, home-manager, nix-darwin-modules, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181572
