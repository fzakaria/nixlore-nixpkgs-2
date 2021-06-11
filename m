From: "legendofa" <legendofa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Anki does not pick up gtk theme
Date: Fri, 11 Jun 2021 22:21:33 +0000
Message-ID: <126630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126630
X-GitHub-Login: legendofa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A system-wide gtk theme is installed in `enviroment.systemPackages` and visible in other applications.
Anki does not pick up this theme. Tried https://faqs.ankiweb.net/anki-not-picking-up-gtk-theme-on-gnome.html with no success (for Gnome not other WMs anyway).

**To Reproduce**
Steps to reproduce the behavior:
1. Install Anki
2. Install system-wide gtk theme

**Expected behavior**
Theme is applied.

**Notify maintainers**

@Profpatsch
@oxij

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.22, NixOS, 20.09.4316.85ed11208f8 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(julian): `""`
 - channels(root): `"nixos-20.09.4316.85ed11208f8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126630
