From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: junction window is slow
Date: Wed, 26 Oct 2022 13:43:35 +0000
Message-ID: <197908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197908
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
running `re.sonny.Junction` from `nix-shell -p junction` displays a transparent window which is only drawn after 40 seconds (I timed it, it's not an exaggeration). Similarly, clicking the menu button takes about 20s to display the menu. Only the close button is "fast".

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `re.sonny.Junction`
2. it's slow
3. ...

### Expected behavior
it displays fast

### Screenshots
on the right is the transparent window and my wallpaper.
![image](https://user-images.githubusercontent.com/12595971/198041626-d6662822-2ce5-4beb-bfb8-805d9b8c8a49.png)

### Additional context
I'm not running gnome, but xfce+i3+picom if it's relevant. But as junction eventually works, something is probably not missing.

### Notify maintainers
cc @hqurve 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.11 (Raccoon), 22.11pre420601.b39fd6e4ede`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos, nixos-unstable"`
 - channels(symphorien): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197908
