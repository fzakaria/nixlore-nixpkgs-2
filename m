From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.11.10 -> 1.11.12
Date: Sat, 29 Oct 2022 15:59:13 +0000
Message-ID: <198146.c1295881993@nixpkgs.nixlore.dev>
In-Reply-To: <198146@nixpkgs.nixlore.dev>
References: <198146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198146#issuecomment-1295881993
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 198146` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- element-desktop
- element-desktop-wayland
- element-web

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

element-desktop-wayland:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

got build log for '/nix/store/73qysja4vgvlxw9vp6axk7s1fayyhzc0-element-desktop' from 'daemon'
When evaluating attribute ‘element-desktop-wayland’:
warning: unused-argument
Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:442:12:
```
    |
442 |          , paths
    |            ^
```
element-web:

got build log for '/nix/store/cfd95amgd4s9xyzaykrxai35841rcv9i-element-web-1.11.12' from 'daemon'
When evaluating attribute ‘element-web’:
warning: unused-argument
Unused argument: `runCommand`.
Near pkgs/applications/networking/instant-messengers/element/element-web.nix:3:3:
```
  |
3 | , runCommand
  |   ^
```
