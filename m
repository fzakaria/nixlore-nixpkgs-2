From: "tyrion" <tyrion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: desktopManager.kodi.enable does not work on 20.03
Date: Sun, 14 Jun 2020 21:25:13 +0000
Message-ID: <90405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90405
X-GitHub-Login: tyrion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `services.xserver.desktopManager.kodi.enable = true` in configuration.nix causes the following error in 20.03:

```
error: The option value `environment.systemPackages.[definition 3-entry 1]' in `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/desktop-managers/kodi.nix' is not of type `package'.
```

**Notify maintainers**
Not sure who is maintaining this so I am tagging the last two persons who made changes: @xaverdh and @ckesg   

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.42, NixOS, 20.03.1950.48723f48ab9 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-hardware, nixos-20.03.1950.48723f48ab9, unstable-20.09pre226148.0f5ce2fac0c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90405
