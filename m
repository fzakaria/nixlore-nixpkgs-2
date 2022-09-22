From: "Zylanx" <Zylanx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: EasyEffects and Nemo: GSettings Schema folders not added to XDG_DATA_DIRS
Date: Thu, 22 Sep 2022 13:41:48 +0000
Message-ID: <192434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192434
X-GitHub-Login: Zylanx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
easyeffects and cinnamon.nemo gsettings schema folders are not added to the XDG_DATA_DIRS variable.

It seems like the wrapGAppsHook isn't working?
I'm still new so not sure if I am just doing something wrong, barely know what gsettings even is.


### Steps To Reproduce
Steps to reproduce the behavior:
1. add `easyeffects cinnamon.nemo` to your systemPackages
2. `gsettings list-schemas` and notice the schemas aren't listed
3. Add the folders in the store to XDG_DATA_DIRS manually
4. `gsettings list-schemas` again and now they appear.

### Expected behavior
I would expect that the gsettings schema folders should automatically be added to the XDG_DATA_DIRS. Maybe I am misunderstanding how it works

### Notify maintainers
@jtojnar  

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.9, NixOS, 22.05 (Quokka), 22.05.3153.20dc478985d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192434
