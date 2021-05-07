From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XEmbed tray icons on MATE became broken
Date: Fri, 07 May 2021 17:18:40 +0000
Message-ID: <122053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122053
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
One of recent packages updates broke XEmbed tray icons on MATE, they lost transparency and have other graphical artifacts. SNI tray icons displayed by the same applet seem to work fine at the same time.

**To Reproduce**
Steps to reproduce the behavior:
1. Install MATE on NixOS unstable
2. Probably nothing else?

**Expected behavior**
No graphical artifacts

**Screenshots**
![изображение](https://user-images.githubusercontent.com/17829319/117485409-dd9cfa00-af57-11eb-80e1-d2e7909c8ac4.png)

**Notify maintainers**
@romildo

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.16-zen1, NixOS, 21.05pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - nixpkgs: `/run/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: mate.mate-panel
# a list of nixos modules affected by the problem
module: services.xserver.desktopManager.mate
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122053
