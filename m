From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trufflehog: specify license
Date: Fri, 20 Jan 2023 00:57:44 +0000
Message-ID: <211686.patch.05c9552d2ee8@nixpkgs.nixlore.dev>
In-Reply-To: <211686@nixpkgs.nixlore.dev>
References: <211686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211686/commits/05c9552d2ee86f30c333c77060056a94403eb5c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/trufflehog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/trufflehog/default.nix b/pkgs/tools/security/trufflehog/default.nix
index c5356e13b019..43a97f8c8005 100644
--- a/pkgs/tools/security/trufflehog/default.nix
+++ b/pkgs/tools/security/trufflehog/default.nix
@@ -27,7 +27,7 @@ buildGoModule rec {
     description = "Find credentials all over the place";
     homepage = "https://github.com/trufflesecurity/trufflehog";
     changelog = "https://github.com/trufflesecurity/trufflehog/releases/tag/v${version}";
-    license = with licenses; [ agpl3 ];
-    maintainers = with maintainers; [ ];
+    license = with licenses; [ agpl3Only ];
+    maintainers = with maintainers; [ fab ];
   };
 }
