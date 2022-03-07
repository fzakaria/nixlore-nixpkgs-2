From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire installs gtk2 via lv2 dependency
Date: Mon, 07 Mar 2022 09:05:38 +0000
Message-ID: <163121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163121
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Enabling xdg-desktop-portal or pipewire audio support installs pipewire that installs lv2 as a dependency, that installs gtk as a dependency, apparently for configuration tools... It would be nice to separate those tools to a separate package to not to pollute every system using pipewire with gtk2.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Activate xdg.portal.enable with gtk/kde backend or services.pipewire.enable

### Expected behavior
Enabling pipewire doesn't install gtk2

### Notify maintainers
@jtojnar @Kranzes @cillianderoiste

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.3-zen1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - channels(root): `"nixos-22.05pre338578.a2e281f5770"`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163121
