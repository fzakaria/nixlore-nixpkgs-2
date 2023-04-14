From: =?utf-8?q?Batuhan_Apayd=C4=B1n?= <batuhan.apaydin@trendyol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slsa-verifier: 2.1.0 -> 2.2.0
Date: Fri, 14 Apr 2023 08:25:31 +0000
Message-ID: <226126.patch.2ce3cb412e58@nixpkgs.nixlore.dev>
In-Reply-To: <226126@nixpkgs.nixlore.dev>
References: <226126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226126/commits/2ce3cb412e58ecb4cbd8011ea7ebcde0f6a31c3e
X-GitHub-Login: developer-guy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Batuhan Apaydın <batuhan.apaydin@trendyol.com>
---
 pkgs/tools/security/slsa-verifier/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/slsa-verifier/default.nix b/pkgs/tools/security/slsa-verifier/default.nix
index c02ff85f04f6..da1d3b6f6c39 100644
--- a/pkgs/tools/security/slsa-verifier/default.nix
+++ b/pkgs/tools/security/slsa-verifier/default.nix
@@ -5,16 +5,16 @@
 
 buildGoModule rec {
   pname = "slsa-verifier";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "slsa-framework";
     repo = "slsa-verifier";
     rev = "v${version}";
-    hash = "sha256-Y4qZMECw3o8Mr4w2mYe2sUyYes4J+SkO3rqfiuSYw2Y=";
+    hash = "sha256-5TILEYrnXNDxtRkCaFHUYAI0w5KSzlUAKovTnJcll90=";
   };
 
-  vendorHash = "sha256-xDJLt9aQW3hJtbC15R+eMRVQOi/dYuYMWMsGNCkjaSQ=";
+  vendorHash = "sha256-xpYXA/j/ClcJl80yh/tbG5jIfL7jdmG+k95Lipr2+RA=";
 
   CGO_ENABLED = 0;
   GO111MODULE = "on";
