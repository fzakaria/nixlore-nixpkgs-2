From: "InLaw" <InLaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoneminder # .nix-profile/share/applications/zoneminder.desktop" has Type= "Link" instead of "Application" or "Service"
Date: Sat, 21 May 2022 12:23:12 +0000
Message-ID: <173882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173882
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:

cat /home/user/.nix-profile/share/applications/zoneminder.desktop
[Desktop Entry]
Version=1.0
Type=Link
Name=ZoneMinder
Comment=
Icon=/nix/store/xcxpyjlfdid5y4zk1admn89sh0p81vaf-zoneminder-1.36.10/share/zoneminder/icons/16x16/icon.xpm
URL=http://localhost/zm/\r



### Expected behavior

.nix-profile/share/applications/zoneminder.desktop" has Type= "Link" instead of "Application" or "Service"



### Notify maintainers
none ?

### Metadata

 - system: `"x86_64-linux"` 
 - host os: `Linux 5.15.39, NixOS, 21.11 (Porcupine)` 
 - multi-user?: `yes` 
 - sandbox: `yes` 
 - version: `nix-env (Nix) 2.3.16` 
 - channels(root): `"nixos-21.11.337514.4c560cc7ee5"` 
 - channels(usera): `"home-manager-21.11, nixgl, nixos-21.11.337514.4c560cc7ee5, nixos-hardware"` 
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173882
