From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] weblate: 4.14 -> 4.14.1
Date: Fri, 22 Apr 2022 14:03:27 +0000
Message-ID: <169797.patch.26aa22f2f90a@nixpkgs.nixlore.dev>
In-Reply-To: <169797@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797/commits/26aa22f2f90ad32355bf146a42521445f2ef2e60
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/weblate/default.nix    | 4 ++--
 pkgs/servers/web-apps/weblate/pyproject.toml | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/web-apps/weblate/default.nix b/pkgs/servers/web-apps/weblate/default.nix
index 259bf4f9c964..e01b03231556 100644
--- a/pkgs/servers/web-apps/weblate/default.nix
+++ b/pkgs/servers/web-apps/weblate/default.nix
@@ -15,8 +15,8 @@
   src = fetchFromGitHub {
     owner = "WeblateOrg";
     repo = "weblate";
-    rev = "weblate-4.14";
-    sha256 = "sha256-PsFYL/yKu90QQ0/XdbVFHY1uTU/6H+YfitqFb6Ic4E8=";
+    rev = "weblate-4.14.1";
+    sha256 = "sha256-p+nwNEgHmMxQLhG+n9/6nywE71vO8kZgq77JwHYqPUs=";
   };
 
   pyproject = ./pyproject.toml;
diff --git a/pkgs/servers/web-apps/weblate/pyproject.toml b/pkgs/servers/web-apps/weblate/pyproject.toml
index c2b8661427b3..fb961dd34850 100644
--- a/pkgs/servers/web-apps/weblate/pyproject.toml
+++ b/pkgs/servers/web-apps/weblate/pyproject.toml
@@ -8,7 +8,7 @@ target-version = ['py37']
 
 [tool.poetry]
 name = "weblate"
-version = "4.14"
+version = "4.14.1"
 description = ""
 authors = ["Your Name <you@example.com>"]
 license = "GPLv3+"
