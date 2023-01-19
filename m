From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_[Backport_release-22.11]_gnome.nautilus:_43.1_?= =?utf-8?q?=E2=86=92_43.2?=
Date: Thu, 19 Jan 2023 13:48:46 +0000
Message-ID: <211581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211581
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bot-based backport to `release-22.11`, triggered by a label in #211016.

* [x] Before merging, ensure that this backport complies with the [Criteria for Backporting](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes).
  * Even as a non-commiter, if you find that it does not comply, leave a comment.

----

Contains a backport of [nautilus!1001](https://gitlab.gnome.org/GNOME/nautilus/-/merge_requests/1001) (commit [[1]](https://gitlab.gnome.org/GNOME/nautilus/-/commit/75992c6797094413a546c5b4867b13450b2a1959) [[2]](https://gitlab.gnome.org/GNOME/nautilus/-/commit/8de662ec89dfc6f7e9ed7b2568fa05e80331003b)) which addresses CVE-2022-37290 - the PoC is available [here](https://gitlab.gnome.org/GNOME/nautilus/-/issues/2376#note_1516782).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211581
base-commit: 247bcfdaa39c87b7b88bbcdeb7e51bc10ae5ddc4
