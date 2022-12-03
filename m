From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lepton: add CVE-2022-4104 to knownVulnerabilities
Date: Sat, 03 Dec 2022 13:02:18 +0000
Message-ID: <204280.patch.1e325909730c@nixpkgs.nixlore.dev>
In-Reply-To: <204280@nixpkgs.nixlore.dev>
References: <204280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204280/commits/1e325909730c619c71ca0f85102e83e3991435c5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 259c543e7fda4708c539738ef9ab027d6aa4a7af)
---
 pkgs/tools/graphics/lepton/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/graphics/lepton/default.nix b/pkgs/tools/graphics/lepton/default.nix
index eb3135032218..f590e7178d67 100644
--- a/pkgs/tools/graphics/lepton/default.nix
+++ b/pkgs/tools/graphics/lepton/default.nix
@@ -20,5 +20,6 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
     maintainers = with maintainers; [ artemist ];
+    knownVulnerabilities = [ "CVE-2022-4104" ];
   };
 }
