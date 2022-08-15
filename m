From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: micro: syntax highlighting no longer working after 2.0.11
Date: Mon, 15 Aug 2022 22:32:41 +0000
Message-ID: <186861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186861
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
While previously working in 2.0.10, syntax highlighting in micro seems to no longer work after upgrading to 2.0.11.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open file in micro that is supported by syntax highlighting (e.g. flake.nix)
2. File type is not recognized, syntax is not highlighted (`ft: unknown` in status bar)

### Expected behavior
Syntax highlighting of file.

### Screenshots
2.0.10
https://user-images.githubusercontent.com/4951663/184730912-5ee60d58-d21b-41c7-bef0-9b5ee3492c26.png
2.0.11
https://user-images.githubusercontent.com/4951663/184730817-9a2063b0-f771-4449-9625-e648dfd54f5d.png
(screenshots are ssh session to NixOS host, issue is present on darwin and NixOS)

### Additional context
Does not seem to be an upstream problem based on https://github.com/zyedidia/micro/issues/2521 -- Arch had same issue, seems tied back to packaging.

edit: building with the Makefile in a `nix develop` shell also produces a binary that has working syntax highlighting.

### Notify maintainers

@dtzWill @sikmir

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.0, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186861
