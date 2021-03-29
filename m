From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: onboard: No status icon in GNOME3
Date: Mon, 29 Mar 2021 14:08:13 +0000
Message-ID: <117942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117942
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When using [Onboard][1] onscreen keyboard with GNOME3 on NixOS, no status icon is shown. In particular i see no way to quit the application without killing it in terminal. (Update: after changing some settings, I managed to display the keyboard in a window with a title bar, so now at least I can quit it with the title bar button.)

[1]: https://launchpad.net/onboard

**To Reproduce**
Steps to reproduce the behavior:
1. Start the application and see no icon even after enabling  [AppIndicator Support][2] and trying different settings in Onboard Settings.

**Expected behavior**
The status icon should appear.

**Additional context**
1. Under Ubuntu on the same machine, the Onboard's status icon appears next to [Caffeine][3]'s status icon.
2. VLC and Zoom show status icons under NixOS when [AppIndicator Support][2] GNOME shell extension is enabled, but not Onboard.

[2]: https://extensions.gnome.org/extension/615/appindicator-support/
[3]: https://extensions.gnome.org/extension/517/caffeine/

**Notify maintainers**
@johnramsden

**Metadata**
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.107-hardened1, NixOS, 20.09.3613.34f85de51bb (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(alexey): `"unstable-21.05pre278688.c0e88185200"`
 - channels(root): `"nixos-20.09.3613.34f85de51bb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  onboard
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117942
