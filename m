From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kmapper: mark broken
Date: Tue, 20 Jun 2023 02:25:20 +0000
Message-ID: <238673.patch.96c3a3ac19fb@nixpkgs.nixlore.dev>
In-Reply-To: <238673@nixpkgs.nixlore.dev>
References: <238673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238673/commits/96c3a3ac19fb152cef36b19564854f68d80270bf
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3b141061769db1b712a027ade19312ac112a9dab)
---
 pkgs/development/python-modules/kmapper/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/kmapper/default.nix b/pkgs/development/python-modules/kmapper/default.nix
index a3788cb123fd..64ad208b3847 100644
--- a/pkgs/development/python-modules/kmapper/default.nix
+++ b/pkgs/development/python-modules/kmapper/default.nix
@@ -45,5 +45,6 @@ buildPythonPackage rec {
     homepage = "https://kepler-mapper.scikit-tda.org/";
     license = licenses.mit;
     maintainers = [ maintainers.costrouc ];
+    broken = true;
   };
 }
