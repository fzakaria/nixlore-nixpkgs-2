From: "Dehumanizer77" <Dehumanizer77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dash-to-panel Gnome extension broken in 20.09
Date: Thu, 26 Nov 2020 09:00:40 +0000
Message-ID: <105001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105001
X-GitHub-Login: Dehumanizer77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
In NixOS 20.09, the dash-to-panel Gnome extension stopped working and produces unexpected behaviour

**To Reproduce**
Steps to reproduce the behavior:
1. install gnomeExtensions.dash-to-panel package along with gnome3 desktop manager
2. log in 
3. run any application

**Expected behavior**
The application works normally.

**Screenshots**
![gnome](https://user-images.githubusercontent.com/1876451/100329566-1fe80580-2fce-11eb-912c-7a365d4d8d95.png)

**Additional context**
When an application is launched, it can't be interacted with, clicking anywhere within the application doesn't do anything, the window is in the foreground and focus is on the small X in the blue circle with the application name (see screenshot), which, if clicked, closes the application.

**Notify maintainers**
@Mounium 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.78, NixOS, 20.09.2016.19db3e5ea27 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2016.19db3e5ea27"`
 - channels(johny): `"nixos-20.09.2016.19db3e5ea27, unstable-21.03pre253635.2247d824fe0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105001
