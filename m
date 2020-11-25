From: "cirno-999" <cirno-999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [KDE] KIO/KApplicationTrader never seems to remember default?
Date: Wed, 25 Nov 2020 20:24:52 +0000
Message-ID: <104932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104932
X-GitHub-Login: cirno-999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
KIO/KApplicationTrader never remembers default apps on KDE. Perhaps that's a non-NixOS way of picking them, but I don't see a option for doing that declaratively.

**To Reproduce**
Steps to reproduce the behavior:
0. use KDE
1. open `renpy`
2. edit some script with system editor (choose system editor in Preferences)
3. pick preferred app to open ad infinitum

**Expected behavior**
Next time you open the script, it just opens in your preferred editor.

**Screenshots**
![image](https://user-images.githubusercontent.com/73712874/100277530-926fcb80-2f63-11eb-988c-873d4fe5f038.png)

**Additional context**
console log:
kf.service.sycoca: Service type not found: "text/.rpy"
kf.service.services: KApplicationTrader: mimeType "text/.rpy" not found

**Notify maintainers**
@ttuegel (kdeFrameworks.kio maintainer.)

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.16, NixOS, 20.09.1469.13d0c311e3a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20201020_e0ca98c`
 - channels(root): `"nixos-20.09.1469.13d0c311e3a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104932
