From: "admercs" <admercs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Visual Studio Code is broken after an update (again)
Date: Mon, 03 Jul 2023 19:49:05 +0000
Message-ID: <241337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241337
X-GitHub-Login: admercs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

VS Code (and VS Codium) opens with a blank white screen after installation. An Electron issue?

### Steps To Reproduce

`nixos-rebuild switch --upgrade`

### Expected behavior

I expect the app to open to the welcome screen.

### Screenshots

https://user-images.githubusercontent.com/65870/53285149-458b0f80-3755-11e9-94f8-9305116bf10d.png

### Additional context

This is a long-standing issue: https://github.com/NixOS/nixpkgs/issues/56236

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.36, NixOS, 23.05 (Stoat), 23.05.1501.0de86059128`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241337
