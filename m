From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnomeExtensions: auto-update and add gnome41Extensions
Date: Tue, 19 Oct 2021 14:16:34 +0000
Message-ID: <142215.patch.050c5948fcc1@nixpkgs.nixlore.dev>
In-Reply-To: <142215@nixpkgs.nixlore.dev>
References: <142215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142215/commits/050c5948fcc15a71eef5e591624c1ee3196651c4
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  10 +
 .../desktops/gnome/extensions/extensions.json | 285 +++++++++---------
 .../gnome/extensions/update-extensions.py     |   1 +
 3 files changed, 155 insertions(+), 141 deletions(-)

[nixlore: this patch is 1341229 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py

The whole patch: https://github.com/NixOS/nixpkgs/commit/050c5948fcc15a71eef5e591624c1ee3196651c4.patch
