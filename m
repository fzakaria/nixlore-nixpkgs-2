From: "genebean" <genebean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 1Password doesn't work on Darwin / macOS
Date: Wed, 13 Sep 2023 12:41:31 +0000
Message-ID: <254944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254944
X-GitHub-Login: genebean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

1Password refuses to run if not in /Applications

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install 1Password via `home.packages._1password-gui` or `environment.systemPackages._1password-gui`
2. Launch from symlink in `~/Home Manager Apps` or `/Applications/Nix Apps`
3. See error that the application must be installed in /Applications prior to it exiting

### Expected behavior
I expect an app that is installed via Nix to be usable

### Screenshot

https://github.com/NixOS/nixpkgs/assets/966789/3e5f86d9-83b8-460b-955b-504c04606249

### Notify maintainers

@timstott @savannidgerinel @sebtm

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/2ayipj5kgy67231fvbl8agsl591kanw8-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254944
