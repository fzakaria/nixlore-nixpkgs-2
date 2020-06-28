From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yaru: no shell theme (for GNOME Shell)
Date: Sun, 28 Jun 2020 09:00:56 +0000
Message-ID: <91710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91710
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Yaru theme does not appear in shell theme selection menu in Gnome Tweaks tool.

**To Reproduce**

1. Install `yaru-theme`
2. Using GNOME Desktop, open Gnome Tweaks and on the Appearance page look for Yaru in Shell theme selection.

**Expected behavior**

I expect Yaru theme to be available for Shell. On Ubuntu 20.04 i have a choice between "Default" and "Yaru Dark".

**Screenshots**

![Gnome Tweaks Window](https://user-images.githubusercontent.com/712698/85943095-0d3da780-b92e-11ea-984f-d432186119e9.png)

**Additional context**

...

**Notify maintainers**

@jD91mZM2 

**Metadata**

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.48-hardened, NixOS, 20.03.2351.f8248ab6d9e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(alexey): `"nixos-17.03-17.03.1949.78e9665b48f, nixos-17.09-17.09.3238.e984f9e48e1"`
 - channels(root): `"nixos-20.03.2351.f8248ab6d9e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

**Links**

`nixpkgs/pkgs/data/themes/yaru/default.nix`:

 * [Latest version in `release-20.03`](https://github.com/NixOS/nixpkgs/blob/release-20.03/pkgs/data/themes/yaru/default.nix)
 * [Latest version in `master`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/themes/yaru/default.nix)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91710
