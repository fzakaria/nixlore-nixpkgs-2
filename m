From: "themukeshmahiya" <themukeshmahiya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Night-Light Feature: Cursor Does Not Follow Night-Light Setting in KDE on NixOS 23.05
Date: Sun, 11 Jun 2023 11:20:21 +0000
Message-ID: <237172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237172
X-GitHub-Login: themukeshmahiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use the night-light feature every day in KDE. In NixOS 22.11, with KDE version 5.26.5, the night-light feature worked well in the X11 option. However, after performing a clean install of NixOS 23.05 and learning a little bit about NixOS on the same machine, everything seems to be working fine except for the fact that the cursor in KDE does not follow the night-light setting. It's worth noting that I have Debian 12 installed on another machine with the same KDE version, and there are no issues of this kind. My NixOS installation is on an old machine, and all open-source drivers are supported.





[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.730.85bcb95aa83`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - channels(tmm): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237172
