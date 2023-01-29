From: "bikathi" <bikathi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env GUI packages not working with appmenu-plugin in XFCE
Date: Sun, 29 Jan 2023 17:22:03 +0000
Message-ID: <213407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213407
X-GitHub-Login: bikathi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Hi. I just recently learnt of the NixOS package system and decided to try it out on my Xubuntu 22.04.1 LTS. I use the `nix-env` command to install and uninstall things, but I am not even 1% good at it, I just learnt of the whole thing today.
I decided to try replacing some snaps on my system with NixOS equivalent and I found all of them (latest versions) and managed to install and all work as expected.
However, I noticed some sort of problem regarding how the packages interact with the [AppMenu Plugin](https://packages.ubuntu.com/bionic/xfce/xfce4-appmenu-plugin) in XFCE which is designed to give you some global menu functionality like what Unity Desktop has. 
The snap versions of the packages worked well with the global menu. Also the menu systems in all these packages have taken a funny font. I'll try linking to some screenshots below:

### Screenshots
## Normal App Menu Behaviour
![normal_app_menu](https://user-images.githubusercontent.com/98804363/215343612-fac46443-6aee-46ee-8e72-5c1c1a07de65.png)
## Botched App Menu Behaviour With Broken Fonts
![botched_app_menu](https://user-images.githubusercontent.com/98804363/215343686-35e14be3-d015-4014-b422-4e145b1906f2.png)

Notice how in the second screenshot the fonts also look off. For context, I uninstalled all of the snap system on my Ubuntu but this issue was there even before uninstalling the gtk-support snaps. What might be causing this, and how do i proceed to fix this? I am fond of the global menu thing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213407
