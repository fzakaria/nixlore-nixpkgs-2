From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_gnome.gnome-music:_42.0_=E2=86=92_42.1?=
Date: Mon, 25 Apr 2022 14:51:17 +0000
Message-ID: <170268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170268
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://gitlab.gnome.org/GNOME/gnome-music/-/compare/42.0...42.1

Overview of changes in 42.1

- Make shuffle shuffle again
- Fix time display in RTL languages
- No longer mismatch art on scrolling
- Fix async queue block on fresh art retrieval

Bugs fixed
- Rework ArtStack to handle cycling widgets better (#500 <https://gitlab.gnome.org/GNOME/gnome-music/issues/500>)
- Shuffle broken in Music 42 (#515 <https://gitlab.gnome.org/GNOME/gnome-music/issues/515>)
- Time is reversed in RTL (#509 <https://gitlab.gnome.org/GNOME/gnome-music/issues/509>)

###### Things done

- [x] Built on x86_64-linux.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170268
base-commit: eca073f6e50b0c3a882559aea71aae975704ad73
