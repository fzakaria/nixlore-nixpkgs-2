From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] freerdp: 2.6.1 -> 2.7.0
Date: Mon, 25 Apr 2022 15:05:58 +0000
Message-ID: <170274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170274
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
New upstream release, including security fix for a [gnome-remote-desktop issue](https://gitlab.gnome.org/GNOME/gnome-remote-desktop/-/issues/95)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested gnome-remote-desktop, both whether it works with normal auth and whether it denies access without auth
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170274
base-commit: 3ee2e79f5d2084d02b6b79134c1fd3dc404c1976
