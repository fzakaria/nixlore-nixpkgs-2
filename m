From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Krita doesn't build.
Date: Wed, 04 Jan 2023 09:26:42 +0000
Message-ID: <209000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209000
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `krita` to `environment.systemPackages`
2. Try to nixos-rebuild

### Build log
https://gist.githubusercontent.com/surfaceflinger/ba2447d65de78286c7fae0a7ea36c50e/raw/baf122b542c33e83a6705241d7fb35fe0bd4da14/krita.log

### Additional context
Log shows `fatal error: cannot write PCH file: No space left on device` but I don't think that's the case, because I have almost 300GB left. Looks like it doesn't build on Hydra either, because it's been trying to build locally for me for few days and flake updates now.

### Notify maintainers
@abbradar @sifmelcara @nek0

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.15, NixOS, 23.05 (Stoat), 23.05.20221231.8ba56d7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209000
