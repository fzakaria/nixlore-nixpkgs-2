From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixosTests.gnome: Revert "add autologin delay to catch GDM failures"
Date: Thu, 20 Jan 2022 12:08:14 +0000
Message-ID: <155862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155862
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#150980

Unfortunately, because of a [bug](https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/2116) in gnome-shell this causes more [failures](https://hydra.nixos.org/build/164881244/nixlog/23) than it catches at the moment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/155862
base-commit: dd2dcbbfe893b6511a6b9fbfa610dd29531bfbc4
