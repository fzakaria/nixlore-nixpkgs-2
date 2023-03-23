From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreeFileSync: No GSettings schemas are installed on the system
Date: Thu, 23 Mar 2023 16:26:57 +0000
Message-ID: <222755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222755
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
(FreeFileSync:95639): GLib-GIO-ERROR **: 04:17:37.147: No GSettings schemas are installed on the system
zsh: trace trap (core dumped)  FreeFileSync

### Steps To Reproduce
Steps to reproduce the behavior:
1. `FreeFileSync`
2. Click on browse

### Expected behavior
Opens file picker.

### Additional context
Should be possible to fix this with wrapGAppsHook. cf. https://github.com/NixOS/nixpkgs/issues/16285

### Notify maintainers

@wegank

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.20, NixOS, 23.05 (Stoat), 23.05pre466479.19cf008bb18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(aroun): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222755
