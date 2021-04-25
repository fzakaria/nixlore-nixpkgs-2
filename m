From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma5Packages.discover: mark as insecure
Date: Sun, 25 Apr 2021 22:08:31 +0000
Message-ID: <120656.patch.e0f4836afc7b@nixpkgs.nixlore.dev>
In-Reply-To: <120656@nixpkgs.nixlore.dev>
References: <120656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120656/commits/e0f4836afc7b9209d9a4dfb6837e95b6972e2e12
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/discover.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/plasma-5/discover.nix b/pkgs/desktops/plasma-5/discover.nix
index a859285e0789..6c49058cdc39 100644
--- a/pkgs/desktops/plasma-5/discover.nix
+++ b/pkgs/desktops/plasma-5/discover.nix
@@ -17,4 +17,7 @@ mkDerivation {
     karchive kconfig kcrash kdbusaddons kdeclarative kio kirigami2 kitemmodels knewstuff kwindowsystem kxmlgui
     plasma-framework
   ];
+  meta.knownVulnerabilities = [
+    "https://kde.org/info/security/advisory-20210310-1.txt"
+  ];
 }
