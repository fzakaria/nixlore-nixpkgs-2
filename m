From: "nasyxx" <nasyxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: macOS sshfs Library not loaded libfuse.2.dylib
Date: Tue, 08 Feb 2022 18:12:34 +0000
Message-ID: <158673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158673
X-GitHub-Login: nasyxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p sshfs --run "sshfs --help"`

### Expected behavior
Show sshfs help info.

### Screenshots
https://user-images.githubusercontent.com/5007613/153049142-89dc795c-e093-43a0-a382-498a40af501f.png

### Additional context
I can make sure that macfuse now uses `libfuse.tbd` instead of `libfuse.dylib`.
https://user-images.githubusercontent.com/5007613/153049316-8a3d0ee5-2ddd-4127-92db-61a19fa12f7e.png

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.3.0, macOS 12.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5.1`
 - channels(Nasy): `"darwin, home-manager, nixpkgs-22.05pre351617.942b0817e89"`
 - channels(root): `"darwin, home-manager, nixpkgs-22.05pre351617.942b0817e89"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158673
