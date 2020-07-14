From: "claudiiii" <claudi+github@grimm.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-desktop, element-web: init at 1.7.0
Date: Tue, 14 Jul 2020 18:22:37 +0000
Message-ID: <93134.patch.a705201e1d77@nixpkgs.nixlore.dev>
In-Reply-To: <93134@nixpkgs.nixlore.dev>
References: <93134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93134/commits/a705201e1d771444667c59c8cc2357c4afb88e21
X-GitHub-Login: claudiiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../element/element-desktop-package.json      |  114 +
 .../element/element-desktop-yarndeps.nix      | 5837 +++++++++++++++++
 .../element/element-desktop.nix               |   81 +
 .../element/element-web.nix                   |   40 +
 .../element/update-element-desktop.sh         |   17 +
 .../riot/riot-desktop-package.json            |  113 -
 .../riot/riot-desktop-yarndeps.nix            | 5685 ----------------
 .../instant-messengers/riot/riot-desktop.nix  |   84 -
 .../instant-messengers/riot/riot-web.nix      |   40 -
 .../riot/update-riot-desktop.sh               |   17 -
 pkgs/top-level/aliases.nix                    |    2 +
 pkgs/top-level/all-packages.nix               |   12 +-
 12 files changed, 6097 insertions(+), 5945 deletions(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/element/element-desktop-package.json
 create mode 100644 pkgs/applications/networking/instant-messengers/element/element-desktop-yarndeps.nix
 create mode 100644 pkgs/applications/networking/instant-messengers/element/element-desktop.nix
 create mode 100644 pkgs/applications/networking/instant-messengers/element/element-web.nix
 create mode 100755 pkgs/applications/networking/instant-messengers/element/update-element-desktop.sh
 delete mode 100644 pkgs/applications/networking/instant-messengers/riot/riot-desktop-package.json
 delete mode 100644 pkgs/applications/networking/instant-messengers/riot/riot-desktop-yarndeps.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/riot/riot-web.nix
 delete mode 100755 pkgs/applications/networking/instant-messengers/riot/update-riot-desktop.sh

[nixlore: this patch is 452694 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json b/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json
diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop-yarndeps.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop-yarndeps.nix
diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
diff --git a/pkgs/applications/networking/instant-messengers/element/element-web.nix b/pkgs/applications/networking/instant-messengers/element/element-web.nix
diff --git a/pkgs/applications/networking/instant-messengers/element/update-element-desktop.sh b/pkgs/applications/networking/instant-messengers/element/update-element-desktop.sh
diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-desktop-package.json b/pkgs/applications/networking/instant-messengers/riot/riot-desktop-package.json
diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-desktop-yarndeps.nix b/pkgs/applications/networking/instant-messengers/riot/riot-desktop-yarndeps.nix
diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix b/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix
diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-web.nix b/pkgs/applications/networking/instant-messengers/riot/riot-web.nix
diff --git a/pkgs/applications/networking/instant-messengers/riot/update-riot-desktop.sh b/pkgs/applications/networking/instant-messengers/riot/update-riot-desktop.sh
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a705201e1d771444667c59c8cc2357c4afb88e21.patch
