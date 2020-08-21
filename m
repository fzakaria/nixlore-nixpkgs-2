From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mirage doesn't start in plasma DE - incompatible Qt version
Date: Fri, 21 Aug 2020 03:53:59 +0000
Message-ID: <95887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95887
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
looks like #37864
```
~ 05:25:29 | Got library name:  "/nix/store/gwb3nsc2gaphv4wapri50plhrrcincg2-pyotherside-1.5.9/lib/qt-5.14.2/qml/io/thp/pyotherside/libpyothersideplugin.so"
F 05:25:29 | Cannot mix incompatible Qt library (version 0x50c07) with this library (version 0x50e02)
```
It does start on gnome, but when I log into plasma it crashes like that.

**To Reproduce**
Steps to reproduce the behavior:
1. install `mirage-im` and use plasma as a desktop enviroment from different channels (e.g. plasma from stable and mirage from unstable, since it's not yet on stable)
2. start mirage

**Expectation**
I would expect to be able to use plasma and mirage at the same time.

**Notify maintainers**

@colemickens

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.57, NixOS, 20.09pre237781.32b46dd897a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre237781.32b46dd897a"`
 - channels(kaine): `"home-manager-20.03, nixpkgs-unstable-20.09pre239228.bd0e645f024"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: mirage-im
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95887
