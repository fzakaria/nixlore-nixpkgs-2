From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Attaching files in zulip fails no GSettings
Date: Mon, 25 Jan 2021 09:35:26 +0000
Message-ID: <110749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110749
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Trying to attach a file

`(zulip:13286): GLib-GIO-ERROR **: 09:28:10.336: No GSettings schemas are installed on the system`

**To Reproduce**
Steps to reproduce the behavior:
1. Open zulip
2. Attach a file
3. Crash

**Expected behavior**

Attach a file successfully

**Additional context**

Looks the same as #100137

Solution should be: https://nixos.org/manual/nixpkgs/unstable/#ssec-gnome-packaging

**Notify maintainers**

@jonafato

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.4, NixOS, 21.03pre261422.1a57d96edd1 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - channels(root): `"home-manager, nixos-21.03pre265130.f217c0ea7c1, nixos-hardware"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110749
