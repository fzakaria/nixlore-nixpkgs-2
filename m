From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vivaldi: Add KDE's Plasma Browser Integration
Date: Mon, 26 Jun 2023 20:27:48 +0000
Message-ID: <239998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239998
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Vivaldi on KDE doesn't have the Plasma Browser Integration support like Firefox does.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start up Vivaldi
2. Install Plasma Browser integration addon
3. The addon will warn that the native messaging host wasn't not found.

### Expected behavior
The addon should load up and not show the error, allowing KDE to interact with it like normal.

### Notify maintainers
@otwieracz
@badmutex

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.34, NixOS, 23.05 (Stoat), 23.05.20230622.ecb441f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239998
