From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rstudio dies when clicking on dropdown on wayland
Date: Tue, 08 Sep 2020 02:49:15 +0000
Message-ID: <97414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97414
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
First of all this bug looks exactly like [this qutebrowser issue](https://github.com/qutebrowser/qutebrowser/issues/5302). Basically it's fixed in Qt 5.15.1. Could someone confirm it?

**To Reproduce**
Steps to reproduce the behavior:
1. Starts rstudio on wayland.
2. Get in the global config menu.
3. Click a dropdown menu.

**Expected behavior**
No crash.

**Screenshots**
[Video](https://streamable.com/fj2ukj)

**Notify maintainers**
Ping @ciil @changlinli @ehmry

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.19, NixOS, 20.03.2910.42674051d12 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2910.42674051d12, nixos-unstable-20.09pre242714.a31736120c5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97414
