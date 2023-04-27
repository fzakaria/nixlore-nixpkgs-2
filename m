From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.annoy: add changelog to meta
Date: Thu, 27 Apr 2023 22:10:31 +0000
Message-ID: <228611.patch.0605bc452284@nixpkgs.nixlore.dev>
In-Reply-To: <228611@nixpkgs.nixlore.dev>
References: <228611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228611/commits/0605bc45228425974b33347fa03303e24f1b1d3b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/annoy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/annoy/default.nix b/pkgs/development/python-modules/annoy/default.nix
index 98f510c0ec9d..c7cf3c353b20 100644
--- a/pkgs/development/python-modules/annoy/default.nix
+++ b/pkgs/development/python-modules/annoy/default.nix
@@ -33,6 +33,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Approximate Nearest Neighbors in C++/Python optimized for memory usage and loading/saving to disk";
     homepage = "https://github.com/spotify/annoy";
+    changelog = "https://github.com/spotify/annoy/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ timokau ];
   };
