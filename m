From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fastfetch: (darwin) wrong icon, colors, and macOS version are shown
Date: Wed, 06 Sep 2023 00:05:35 +0000
Message-ID: <253545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253545
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Fastfetch (on Darwin) have wrong icon, accent colors, and macOS version shown

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix run nixpkgs#fastfetch

### Expected behavior
Correct icon, accent color, and macOS version are shown

### Screenshots
(nixpkgs's fastfetch, and homebrew's fastfetch)
https://github.com/NixOS/nixpkgs/assets/68757440/4345abf6-5bd7-4e73-8fd7-e134e3e4da2f

### Additional context
Add any other context about the problem here.

### Notify maintainers

@Gerg-L @FedericoSchonborn @khaneliman

### Metadata
(I have no idea why is it saying I am on macOS 10.16, I am on macOS 13.5.1 instead)
(username removed)
```
~ ❯ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/Users/username/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253545
