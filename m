From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon: screenshots of windows missing window decoration
Date: Tue, 13 Oct 2020 19:56:53 +0000
Message-ID: <100442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100442
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
this is an issue that exists for a long time. i'm not sure in which case it happens. let's collect situations

### Screenshot has window decoration

- Chromium
- Steam
- elementary Files
- elementary Videos
- elementary Music
- elementary Calculator
- elementary Terminal
- Pantheon System Settings
- Remmina
- elementary Web
- Gnumeric with cells selected
- Mahjongg
- Meld
- Notes-Up
- Gajim
- Dino
- Firefox
- darktable
- Fractal
- GNOME Disks

### window decoration missing

- Atom (Electron 5.0.13)
- KeePassXC (Qt 5.15.0)
- Signal (Electron/8.3.4)
- XTerm
- Gimp
- HexChat
- Kdenlive (Qt 5.14.2, xcb windowing system)
- Mumble (Qt 5.14.2.)
- Audacity with file open (wxWidgets 3.0.4)

### just black image (parts missing)

- OBS
- Gimp without image opened
- Gnumeric without cells selected
- Audacity without file opened

**To Reproduce**
Steps to reproduce the behavior:
1. do screenshot with ALT + PRINT when a window is active

**Expected behavior**
all windows should have window decoration

**Screenshots**
![Screenshot from 2020-10-13 21-14-22](https://user-images.githubusercontent.com/91113/95905385-147fa880-0d99-11eb-820c-766c9413a9ca.png)

![Screenshot from 2020-10-13 21-16-24](https://user-images.githubusercontent.com/91113/95905717-7f30e400-0d99-11eb-936b-18b8897a1a0d.png)


should look like this

![Screenshot from 2020-10-13 21-17-51](https://user-images.githubusercontent.com/91113/95905822-9bcd1c00-0d99-11eb-92f1-59d55d141e7a.png)

OBS

![Screenshot from 2020-10-13 21-25-02](https://user-images.githubusercontent.com/91113/95906735-ccfa1c00-0d9a-11eb-87bf-7fba7af78701.png)

should look like this :smile: 
![Screenshot from 2020-10-13 21-25-42](https://user-images.githubusercontent.com/91113/95906747-d1263980-0d9a-11eb-801d-5cb88874487d.png)

Gnumeric without cells selected

![Screenshot from 2020-10-13 21-36-35](https://user-images.githubusercontent.com/91113/95907770-5e1dc280-0d9c-11eb-9ed8-d84d8982cfd6.png)

Audacity without file opened

![Screenshot from 2020-10-13 21-46-59](https://user-images.githubusercontent.com/91113/95909007-18fa9000-0d9e-11eb-8fdc-7da831def3b5.png)


**Additional context**


**Notify maintainers**
@worldofpeace 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.13, NixOS, 20.09beta992.7badbf18c45 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"home-manager-20.09, nixos-20.09beta992.7badbf18c45, nixos-hardware, nixos-unstable-21.03pre246062.420f89ceb26"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100442
