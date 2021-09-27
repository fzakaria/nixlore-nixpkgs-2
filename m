From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The screen backlight of my laptop cannot be changed using nvidia and gnome wayland
Date: Mon, 27 Sep 2021 13:17:05 +0000
Message-ID: <139627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139627
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

My laptop (thinkpad x1 extreme gen2) has an intel gpu and an nvidia gpu. I disable the intel gpu in BIOS and use the nvidia gpu alone because in this case, it is much easier for me to use external display.

On nixos, I cannot change the backlight using gnome wayland session. I can if I switch to x11 session.

I also have gentoo installed on my laptop, and using gentoo I can change the backlight.

I find that on nixos, `/sys/class/backlight` is empty, both on wayland and x11 session. However, on gentoo, it has a item and I can write to one file to change my screen backlight.

### Steps To Reproduce
Steps to reproduce the behavior:
1. set a laptop to only use an nvidia card
2. install nixos
3. login to gnome wayland session

### Expected behavior
I can change the screen backlight using gnome's icon.

### Screenshots
the icon to change screen backlight doesn't show up.
![cannot_change_screen_backlight](https://user-images.githubusercontent.com/75130626/134912918-f5d80524-7e0c-4f64-a027-1241f84167ed.png)


### Notify maintainers
no maintainer for now. @baracoder drops the maintainership a few days ago

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.64, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139627
