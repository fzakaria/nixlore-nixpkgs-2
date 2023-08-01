From: "antoniocorbi" <antoniocorbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs29-rc1 slow scroll + slow screen update on cursor hover
Date: Tue, 01 Aug 2023 15:38:05 +0000
Message-ID: <246589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246589
X-GitHub-Login: antoniocorbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Update after opening the issue

Archlinux has a different emacs29 pkg for the wayland version that I wasn't using. 
After installing the emacs29 wayland version in Arch, the same slow scroll is present.

Sorry for the noise.

### Describe the bug
After installing emacs29-pgtk (current Nixos version is emacs29-rc1)  on wayland with swayfx  I observe a slow scroll and screen update when hovering with the mouse cursor some text. Also the CPU usage increases at 100% during scroll.

If I instead install emacs29 or emacs29-gtk3 it works Ok.

I've just installed emacs 29.1 final on a spare Archlinux machine I have (also wayland + swayfx)  and it works without problem, so I don't know if there are some emacs changes between emacs29-rc1 and emacs29-final that resolve this problem.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install emacs29

### Expected behavior
Good scroll update and better cpu usage.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.6, NixOS, 23.11 (Tapir), 23.11pre509237.fb942492b7a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"home-manager, nixos"`
 - channels(acorbi): `"nixpkgs-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246589
