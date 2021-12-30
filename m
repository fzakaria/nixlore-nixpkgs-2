From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Autologin on sddm plasmawayland crashes on start
Date: Thu, 30 Dec 2021 15:24:30 +0000
Message-ID: <152726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152726
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If autologin is enabled and plasmawayland is the default session, the entire sddm session crashes on startup.
Weirdly if autologin is disabled it works normally.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.xserver.displayManager.autologin.enable=true`
2. `services.xserver.displayManager.defaultSession ="plasmawayland"`
3. reload and reboot

### Expected behavior
No crashes, the session proceeds normally

### Notify maintainers

@NixOS/qt-kde

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.4, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/store/3c249himjn7sh3cwnapmh5qgrnmd42xg-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152726
