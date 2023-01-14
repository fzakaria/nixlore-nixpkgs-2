From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gnome2.gnome_python: remove
Date: Sat, 14 Jan 2023 16:15:46 +0000
Message-ID: <210726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210726
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- #39976

I assume it is safe to remove this since python2 is marked as insecure anyway. Maintain these packages  out of tree or port your app to use gobject introspection bindings.

- https://wiki.gnome.org/Projects/GObjectIntrospection
- https://wiki.gnome.org/Projects/PyGObject

This is removed in debian in 2019.01: https://tracker.debian.org/pkg/gnome-python &  https://tracker.debian.org/pkg/gnome-python-desktop

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/210726
base-commit: 3a9b551601446eb20f028b9ae3397709666d9387
