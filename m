From: "wizardwatch" <wizardwatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Krita is missing a dependency
Date: Tue, 11 May 2021 16:25:05 +0000
Message-ID: <122601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122601
X-GitHub-Login: wizardwatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Krita requires breeze-icons for it's buttons which is currently either miss configured or missing.

**To Reproduce**
Steps to reproduce the behavior:
1. Use nixos unstable
2. Install krita without breeze-icons, missing icons on buttons.
3. Install breeze-icons, icons show.

**Expected behavior**
Icons to show on buttons. 

**Screenshots**
![image](https://user-images.githubusercontent.com/48140117/117850258-218f4800-b253-11eb-9e6d-dae488bf3bf4.png)

![image](https://user-images.githubusercontent.com/48140117/117850300-29e78300-b253-11eb-8e69-caa7ecdd1cef.png)


**Additional context**
This is my first issue, I am kind of shaky on Nix packaging. Sorry if I got something wrong. 

**Notify maintainers**
@abbradar 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.32, NixOS, 21.05pre287596.ae1c8ede09b (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(wyatt): `"nixos-21.05pre281538.9e377a6ce42"`
 - channels(root): `"nixos-21.05pre287596.ae1c8ede09b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122601
