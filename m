From: "jerbaroo" <jerbaroo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plymouth option still allows text during boot
Date: Fri, 02 Oct 2020 21:38:53 +0000
Message-ID: <99425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99425
X-GitHub-Login: jerbaroo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Enabling the Plymouth boot option `boot.plymouth.enable = true;` still results in text message during boot. Furthermore the Plymouth image disappears for a moment and then reappears.

https://discourse.nixos.org/t/how-can-i-set-up-silent-boot/4550/12

**To Reproduce**
Steps to reproduce the behavior:
1. Enable `boot.plymouth.enable = true;
2. reboot

**Expected behavior**
Plymouth boot logo until the displayManager password entry form is shown


**Notify maintainers**
@ElvishJerricco 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.67, NixOS, 20.03.3087.b4db68ff563 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(jeremy): `""`
 - channels(root): `"nixos-20.03.3087.b4db68ff563, nixos-unstable-20.09pre239318.c59ea8b8a0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99425
