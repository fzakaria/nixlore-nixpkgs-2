From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gogs: mark as secure again
Date: Sat, 03 Apr 2021 10:21:43 +0000
Message-ID: <118390.patch.83c9a97bc70d@nixpkgs.nixlore.dev>
In-Reply-To: <118390@nixpkgs.nixlore.dev>
References: <118390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118390/commits/83c9a97bc70d2d52168fd116e253414f27066289
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gogs/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/applications/version-management/gogs/default.nix b/pkgs/applications/version-management/gogs/default.nix
index 9d31ef4676c4..b574c03248f1 100644
--- a/pkgs/applications/version-management/gogs/default.nix
+++ b/pkgs/applications/version-management/gogs/default.nix
@@ -46,11 +46,5 @@ buildGoModule rec {
     homepage = "https://gogs.io";
     license = licenses.mit;
     maintainers = [ maintainers.schneefux ];
-    knownVulnerabilities = [
-      "CVE-2018-15178"
-      "CVE-2020-9329"
-      "CVE-2020-14958"
-      "CVE-2020-15867"
-    ];
   };
 }
