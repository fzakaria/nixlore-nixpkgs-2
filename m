From: =?utf-8?q?Joel_H=C3=B6ner?= <joel@zyantific.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delta: explicitly set mainProgram
Date: Thu, 28 Sep 2023 20:43:46 +0000
Message-ID: <257896.patch.cc3c06554b0b@nixpkgs.nixlore.dev>
In-Reply-To: <257896@nixpkgs.nixlore.dev>
References: <257896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257896/commits/cc3c06554b0bcf77e073a4debf16f2a9e50f2132
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/delta/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/delta/default.nix b/pkgs/applications/version-management/delta/default.nix
index 79c511ec2c8c..7038ed13dc89 100644
--- a/pkgs/applications/version-management/delta/default.nix
+++ b/pkgs/applications/version-management/delta/default.nix
@@ -54,5 +54,6 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/dandavison/delta/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ marsam zowoq SuperSandro2000 figsoda ];
+    mainProgram = "delta";
   };
 }
