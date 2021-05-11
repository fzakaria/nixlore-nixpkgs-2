From: "ilmari-lauhakangas" <ilmari-lauhakangas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FileZilla file dialogs cause crash with GLib-GIO-ERROR **: No GSettings schemas are installed on the system
Date: Tue, 11 May 2021 12:12:35 +0000
Message-ID: <122574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122574
X-GitHub-Login: ilmari-lauhakangas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Opening a file dialog in FileZilla causes a crash.
When launching via terminal, it says
`GLib-GIO-ERROR **: No GSettings schemas are installed on the system`

**To Reproduce**
Steps to reproduce the behavior:
1. In FileZilla, navigate to File - Import

**Additional context**
KDE Plasma X11 session.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.16, NixOS, 21.05pre287596.ae1c8ede09b (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(root): `"nixos-21.05pre287596.ae1c8ede09b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122574
