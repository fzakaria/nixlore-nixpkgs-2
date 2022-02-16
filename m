From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Wed, 16 Feb 2022 17:13:04 +0000
Message-ID: <160343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://discourse.gnome.org/t/gnome-42-released/9255
http://release.gnome.org/42
[Introducing GNOME 42 - YouTube](https://youtu.be/du-2QpWbiLU)

https://github.com/NixOS/nixpkgs/projects/44

This time starting a bit early.

-----

Main pain points:

- ~~libsoup3 migration https://gitlab.gnome.org/GNOME/libsoup/-/issues/218~~ does not look ready for this cycle, let’s stay on libsoup 2 when possible
- gtk4 migration https://gitlab.gnome.org/GNOME/Initiatives/-/issues/26

Processes can only link against one version of the library (even transitively), or there will be symbol clashes!

----

cc @NixOS/gnome 

https://hydra.nixos.org/jobset/nixpkgs/gnome

---
GitHub: https://github.com/NixOS/nixpkgs/pull/160343
base-commit: 7bd96c43cf54088e660967940f6d02056e0c0c8e
