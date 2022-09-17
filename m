From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitls: 1.0.3 -> 1.0.4
Date: Sat, 17 Sep 2022 13:36:54 +0000
Message-ID: <191661.patch.fb2a9c8fe4d2@nixpkgs.nixlore.dev>
In-Reply-To: <191661@nixpkgs.nixlore.dev>
References: <191661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191661/commits/fb2a9c8fe4d2743042bc58139409ad4fddd92f11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gitls/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/gitls/default.nix b/pkgs/tools/security/gitls/default.nix
index f6ef854ce810..4cda10b38057 100644
--- a/pkgs/tools/security/gitls/default.nix
+++ b/pkgs/tools/security/gitls/default.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "gitls";
-  version = "1.0.3";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "hahwul";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-snoWnq+xmaxWzFthhO/gOYQDUMbpIZR9VkqcPaHzS6g=";
+    hash = "sha256-kLkH/nNidd1QNPKvo7fxZwMhTgd4AVB8Ofw0Wo0z6c0=";
   };
 
-  vendorSha256 = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
+  vendorSha256 = null;
 
   passthru.tests.version = testers.testVersion {
     package = gitls;
