From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] notejot: 3.2.0 -> 3.3.3 (tagged 3.4.9)
Date: Sat, 01 Jan 2022 02:33:20 +0000
Message-ID: <153022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153022
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/lainsce/notejot/releases

This is a follow up of the libadwaita 1.0.0 update (#152948) as it breaks notejot 3.2.0 in runtime (i.e. blank window due to the `can-navigate-back` rename). Notejot 3.3.3 requires at least libadwaita 1.0.0.beta.1. So this should not be merged before the libadwaita 1.0.0 update is merged, and must get merged before the libadwaita 1.0.0 update reaches nixos-unstable.

I have tested this with libadwaita 1.0.0.beta.1 and basic functionality works. ~~Not sure if this still works with 1.0.0 but I haven't found breaking change from their [change log](https://gitlab.gnome.org/GNOME/libadwaita/-/blob/main/NEWS) yet.~~ Still works with 1.0.0.

![2022-01-02 09-56-58 的屏幕截图](https://user-images.githubusercontent.com/20080233/147864038-fb2cc1fa-9ac8-4c32-8fcd-49874a9f3b77.png)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/153022
base-commit: 548dc7c056c62ed92891507e5b345cd93aa96208
