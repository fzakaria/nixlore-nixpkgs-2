From: "Victor Luft" <victor@luft.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sublime-merge: 2020 -> 2033
Date: Wed, 02 Sep 2020 13:52:46 +0000
Message-ID: <96957.patch.d5006bb20bf0@nixpkgs.nixlore.dev>
In-Reply-To: <96957@nixpkgs.nixlore.dev>
References: <96957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96957/commits/d5006bb20bf08dec54a3c291bbc81a0580f382e3
X-GitHub-Login: victorluft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/version-management/sublime-merge/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/sublime-merge/default.nix b/pkgs/applications/version-management/sublime-merge/default.nix
index 3895de33ee56..e5f7f8cbeb0d 100644
--- a/pkgs/applications/version-management/sublime-merge/default.nix
+++ b/pkgs/applications/version-management/sublime-merge/default.nix
@@ -4,8 +4,8 @@ let
   common = opts: callPackage (import ./common.nix opts);
 in {
   sublime-merge = common {
-    buildVersion = "2020";
-    sha256 = "0r5qqappaiicc4srk08az2vx42m7b6a75yn2ji5pv4w4085hlrzp";
+    buildVersion = "2033";
+    sha256 = "1ym806df2hsw1ml932mshlw7cdxfi6jwa3mkh5m7gbmn7qwpm4xb";
   } {};
 
   sublime-merge-dev = common {
