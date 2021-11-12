From: "George Thomas" <georgefsthomas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Unqualify fetchpatch
Date: Fri, 12 Nov 2021 23:44:25 +0000
Message-ID: <145702.patch.0c2057929358@nixpkgs.nixlore.dev>
In-Reply-To: <145702@nixpkgs.nixlore.dev>
References: <145702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145702/commits/0c205792935849b9cc76b3d72293d0e33c221169
X-GitHub-Login: georgefst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/droopy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/droopy/default.nix b/pkgs/applications/networking/droopy/default.nix
index 7b1debe8cf8c..e6dca02dace7 100644
--- a/pkgs/applications/networking/droopy/default.nix
+++ b/pkgs/applications/networking/droopy/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
       url = "https://patch-diff.githubusercontent.com/raw/stackp/Droopy/pull/30.patch";
       sha256 = "Y6jBraKvVQAiScbvLwezSKeWY3vaAbhaNXEGNaItigQ=";
     })
-    (pkgs.fetchpatch {
+    (fetchpatch {
       url = "https://patch-diff.githubusercontent.com/raw/stackp/Droopy/pull/31.patch";
       sha256 = "1ig054rxn5r0ph4w4fhmrxlh158c97iqqc7dbnc819adn9nw96l5";
     })
