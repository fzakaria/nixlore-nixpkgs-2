From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tdesktop: group voice chat is stuck on "connecting"
Date: Sun, 16 Oct 2022 06:37:35 +0000
Message-ID: <196239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196239
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On current `nixos-unstable` 4428e23312933a196724da2df7ab78eb5e67a88e, `tdesktop` (4.2.4)  group voice chat will be stuck on "connecting" forever, while private group voice works. This issue exists when connecting from different countries, using different account, with or without proxy, so it seems not really a "connection issue".

### Steps To Reproduce

1. Start a voice chat in a private group.
2. See it stuck on "connecting" phase forever.

### Expected behavior
Successfully starts or joins a voice chat.

### Additional context
1. Group chat and live stream are broken.
1. Private (one to one) voice chat works without issues.
1. Flatpak's version of telegram works. (Its font is broken though)

### Notify maintainers
@NickCao 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.0, NixOS, 22.11 (Raccoon), 22.11.20221014.4428e23`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/store/r2s8wcc8n4c72p9zg5gsacg8nmdhjvka-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196239
