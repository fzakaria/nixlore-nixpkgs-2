From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] polaris: init at 0.13.5
Date: Fri, 17 Jun 2022 18:18:04 +0000
Message-ID: <178052.patch.efafbef585de@nixpkgs.nixlore.dev>
In-Reply-To: <178052@nixpkgs.nixlore.dev>
References: <178052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178052/commits/efafbef585dea866e612b700631817adb64a6c01
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Polaris is a self-hosted music streaming server, with a
web and android frontend. The web frontend is included.
https://github.com/agersant/polaris

Polaris-web uses an odd versioning schema: 'build-X'. We reuse
the upstream tags. Polaris CI releases automatically bundle the
latest available version of polaris-web, however 'polaris' has seen
no release since april 2021, while polaris-web has had 5 version
bumps since. Currently we package the version of polaris-web
bundled with polaris on github. Once the newer versions are tested
we might upgrade.
---
 pkgs/servers/polaris/default.nix          |   56 +
 pkgs/servers/polaris/node-composition.nix |   17 +
 pkgs/servers/polaris/node-packages.nix    | 9824 +++++++++++++++++++++
 pkgs/servers/polaris/update-web.sh        |   31 +
 pkgs/servers/polaris/update.sh            |   18 +
 pkgs/servers/polaris/web.nix              |   79 +
 pkgs/top-level/all-packages.nix           |    4 +
 7 files changed, 10029 insertions(+)
 create mode 100644 pkgs/servers/polaris/default.nix
 create mode 100644 pkgs/servers/polaris/node-composition.nix
 create mode 100644 pkgs/servers/polaris/node-packages.nix
 create mode 100755 pkgs/servers/polaris/update-web.sh
 create mode 100755 pkgs/servers/polaris/update.sh
 create mode 100644 pkgs/servers/polaris/web.nix

[nixlore: this patch is 396282 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/polaris/default.nix b/pkgs/servers/polaris/default.nix
diff --git a/pkgs/servers/polaris/node-composition.nix b/pkgs/servers/polaris/node-composition.nix
diff --git a/pkgs/servers/polaris/node-packages.nix b/pkgs/servers/polaris/node-packages.nix
diff --git a/pkgs/servers/polaris/update-web.sh b/pkgs/servers/polaris/update-web.sh
diff --git a/pkgs/servers/polaris/update.sh b/pkgs/servers/polaris/update.sh
diff --git a/pkgs/servers/polaris/web.nix b/pkgs/servers/polaris/web.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/efafbef585dea866e612b700631817adb64a6c01.patch
