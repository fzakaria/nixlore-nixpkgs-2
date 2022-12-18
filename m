From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RetroArch UI missing icons / looks ugly
Date: Sun, 18 Dec 2022 12:27:09 +0000
Message-ID: <206696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206696
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
RetroArch from Nixpkgs lacks icons / assets (see screenshots below) and looks ugly.

I believe it's been like this for years, but I thought it'd be good to document. AFAIR, upstream mixes user data and program data in their config (e.g. `~/.config/retroarch/retroarch.cfg`), which could mean that we might need fix some of this upstream. (IMHO, assets is part of the program, not user data.)

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A retroarch` (or `nix-build -A retroarchFull`)
2. `./result/bin/retroarch`
3. Look at the ugly UI without icons.

### Expected behavior
I expect the UI to have icons and look OK, like it does with the flatpak package.

### Screenshots
RetroArch from Nixpkgs (bad):
![retroarch](https://user-images.githubusercontent.com/133602/208297751-79806030-2be4-41b3-989b-6b0eec8b52c3.png)

RetroArch from flathub (good):
![retroarch-flatpak](https://user-images.githubusercontent.com/133602/208297830-fa16d8c2-c1c8-4d9b-8ee3-d10bbdbff414.png)

### Notify maintainers
@thiagokokada @matthewbauer @kolbycrouch @aanderse @edwtjo @MP2E 

### Metadata
Nixpkgs master and release-22.11. (And probably all the way back to the initial Nix expression.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206696
