From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: programs.neovim.enable makes neovim unable to read configurations.
Date: Wed, 18 Aug 2021 08:03:57 +0000
Message-ID: <134617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134617
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When i enable neovim through  programs.neovim.enable neovim is unable to load any config, when i install it with environment.systemPackages = pkgs.neovim everything works.
### Steps To Reproduce
Steps to reproduce the behavior:
Add programs.neovim.enable = true; to you config.nix.

### Expected behavior
Neovim should be able to read ~/.config/nvim/init.vim

### Notify maintainers
@teto @dasJ 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.10-xanmod1-cacule, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre309163.23485f23ff8"`
 - channels(quantmint): `"nixos-21.11pre306790.0dde1033180"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```console

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: programs.neovim.enable
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134617
