From: "alsvartr" <alsvartr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plank: gsettings schema not installed
Date: Tue, 08 Jun 2021 14:00:54 +0000
Message-ID: <126212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126212
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Schema files stored in /nix/store/a50527864xv4zk74mgyfc2qm48806bw9-plank-0.11.89/share/gsettings-schemas/plank-0.11.89/glib-2.0/schemas/ but not installed in gsettings, so other applications can't get it (for example dash-to-plank gnome extension).
I suppose that maybe directory need to be added to XDG_DATA_DIRS so gsettings can find schema.

**To Reproduce**
1. install nixos.plank
2. gsettings list-schemas | grep plank

**Expected behavior**
Schema installed in gsettings.

**Notify maintainers**
@davidak 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.7, NixOS, 21.05.804.5de44c15758 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.804.5de44c15758, home-manager-20.09, nixos-hardware, nixos-unstable-21.11pre294109.fbfb79400a0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126212
