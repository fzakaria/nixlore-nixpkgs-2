From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Wacom + GNOME] "Map to Monitor" in gnome settings not working.
Date: Fri, 12 Nov 2021 12:42:55 +0000
Message-ID: <145627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145627
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After plug Wacom table, the settings in gnome settings
"Wacom Tablet" - "Tablet" - "Map to Monitor" not working.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable Wacom driver, `services.xserver.wacom.enable = true;`
2. Open GNOME Settings app, navigate to Wacom Table config.
3. All settings items in "Map to Monitor" are not working : (

### Screenshots
![image](https://user-images.githubusercontent.com/25173827/141468777-8fd56ebb-5659-491c-aa13-39ec50b4917f.png)

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.16-xanmod1-cacule, NixOS, 21.05.20211110.9e86f5f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"agenix, nixos-21.05.4044.e74894146a4, nixos-hardware, nixos-unstable-21.11pre328987.c935f5e0add"`
 - channels(vanilla): `"home-manager, nixpkgs-21.11pre328987.c935f5e0add"`
 - nixpkgs: `/home/vanilla/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145627
