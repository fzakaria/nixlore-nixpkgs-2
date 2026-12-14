From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inventree: 1.7.2 -> 1.7.6
Date: Mon, 14 Dec 2026 02:43:52 +0000
Message-ID: <602158.patch.8d371c65828b@nixpkgs.nixlore.dev>
In-Reply-To: <602158@nixpkgs.nixlore.dev>
References: <602158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602158/commits/8d371c65828b778bd1aa5f9b6e3db074436775fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inventree/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
index e6f18d404646..8db28a9a3937 100644
--- a/pkgs/by-name/in/inventree/package.nix
+++ b/pkgs/by-name/in/inventree/package.nix
@@ -16,12 +16,12 @@
 }:
 let
 
-  version = "1.7.2";
+  version = "1.7.6";
   src = fetchFromGitHub {
     owner = "inventree";
     repo = "inventree";
     tag = "${version}";
-    hash = "sha256-M84zGNyR39ya+fbBxonJaAfzQIyAT4pf3J4NvOc8CBQ=";
+    hash = "sha256-yTnsX+3HHfwi979uuYQsNvzCw8DZPwFIfYgsUa/ADEo=";
     postCheckout = ''
       git -C $out rev-parse HEAD > $out/commit_hash.txt
       git -C $out show -s --format=%cd --date=short HEAD > $out/commit_date.txt
