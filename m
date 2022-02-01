From: "Ember 'n0emis' Keske" <git@n0emis.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] zammad: init at 5.0.2
Date: Tue, 01 Feb 2022 12:36:27 +0000
Message-ID: <157693.patch.7cf49c38a594@nixpkgs.nixlore.dev>
In-Reply-To: <157693@nixpkgs.nixlore.dev>
References: <157693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157693/commits/7cf49c38a5943571ce523700bd896f0fdadc8224
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Rok Garbas <rok@garbas.si>
---
 .../networking/misc/zammad/0001-nulldb.patch  |   15 +
 .../networking/misc/zammad/default.nix        |  134 +
 .../networking/misc/zammad/gemset.nix         | 2834 +++++++++++++++++
 .../networking/misc/zammad/source.json        |    7 +
 .../networking/misc/zammad/update.nix         |   35 +
 .../networking/misc/zammad/update.sh          |   65 +
 .../networking/misc/zammad/yarn.lock          | 2347 ++++++++++++++
 .../networking/misc/zammad/yarn.nix           | 2669 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |    2 +
 9 files changed, 8108 insertions(+)
 create mode 100644 pkgs/applications/networking/misc/zammad/0001-nulldb.patch
 create mode 100644 pkgs/applications/networking/misc/zammad/default.nix
 create mode 100644 pkgs/applications/networking/misc/zammad/gemset.nix
 create mode 100644 pkgs/applications/networking/misc/zammad/source.json
 create mode 100644 pkgs/applications/networking/misc/zammad/update.nix
 create mode 100755 pkgs/applications/networking/misc/zammad/update.sh
 create mode 100644 pkgs/applications/networking/misc/zammad/yarn.lock
 create mode 100644 pkgs/applications/networking/misc/zammad/yarn.nix

[nixlore: this patch is 282866 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/misc/zammad/0001-nulldb.patch b/pkgs/applications/networking/misc/zammad/0001-nulldb.patch
diff --git a/pkgs/applications/networking/misc/zammad/default.nix b/pkgs/applications/networking/misc/zammad/default.nix
diff --git a/pkgs/applications/networking/misc/zammad/gemset.nix b/pkgs/applications/networking/misc/zammad/gemset.nix
diff --git a/pkgs/applications/networking/misc/zammad/source.json b/pkgs/applications/networking/misc/zammad/source.json
diff --git a/pkgs/applications/networking/misc/zammad/update.nix b/pkgs/applications/networking/misc/zammad/update.nix
diff --git a/pkgs/applications/networking/misc/zammad/update.sh b/pkgs/applications/networking/misc/zammad/update.sh
diff --git a/pkgs/applications/networking/misc/zammad/yarn.lock b/pkgs/applications/networking/misc/zammad/yarn.lock
diff --git a/pkgs/applications/networking/misc/zammad/yarn.nix b/pkgs/applications/networking/misc/zammad/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7cf49c38a5943571ce523700bd896f0fdadc8224.patch
