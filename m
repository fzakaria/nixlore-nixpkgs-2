From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve discoverability of options which are directly related to using packages on NixOS
Date: Tue, 21 Mar 2023 22:27:35 +0000
Message-ID: <222431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222431
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Some options, typically `programs.<name>.enable`, but also for example `virtualisation.virtualbox.host.enable`, or even `services.<name>` directly relate to installing or using a package in NixOS.
I wished that when searching for `steam` in https://search.nixos.org/packages, I would be directly informed that to install this on NixOS, I actually need to use the option `programs.steam.enable`.

## Proposal

One option is to add the information in `longDescription`, similarly to how [solaar indicates the appropriate option](https://search.nixos.org/packages?channel=22.11&show=solaar&from=0&size=50&sort=relevance&type=packages&query=solaar).

Another option would be to add a dedicated meta entry such as `relatedOptions` to point to all the options which are very relevant to then package, and to make it visible in  https://search.nixos.org/packages.

What do you think? Any better idea?

## Issues

https://github.com/NixOS/nixpkgs/issues/221698 steam
https://github.com/NixOS/nixpkgs/issues/196280 partition-manager
https://github.com/NixOS/nixpkgs/issues/12756 evolution
https://github.com/vlinkz/nix-software-center/issues/26

## PRs

https://github.com/NixOS/nixpkgs/pull/122424 solaar
https://github.com/NixOS/nixpkgs/pull/222390 steam
https://github.com/NixOS/nixpkgs/pull/222397 partition-manager
https://github.com/NixOS/nixpkgs/pull/222403 virtualbox
https://github.com/NixOS/nixpkgs/pull/222405 docker
https://github.com/NixOS/nixpkgs/pull/222406 podman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222431
