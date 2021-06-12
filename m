From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-todo evolution data server backend does not seem to work
Date: Sat, 12 Jun 2021 19:39:49 +0000
Message-ID: <126701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126701
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
gnome-todo cannot create caldav based lists and cannot see caldav-based lists created in evolution

**To Reproduce**
Steps to reproduce the behavior:
1. click on add new list
2. type a name
2. clik on the button to change storage backend
3. only local is proposed

I can't screenshot because it's a popup...

1. create a caldav list in evolution
2. don't see it in gnome-todo

**Additional context**
I thought it was because we don't build the ews plugin but it seems we do.

**Notify maintainers**
@NixOS/gnome 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.42, NixOS, 21.05.906.cedcf2565c6 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.906.cedcf2565c6, nixos-unstable-21.11pre294801.432fc2d9a67, nixos-hardware"`
 - channels(symphorien): `"home-manager-21.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126701
