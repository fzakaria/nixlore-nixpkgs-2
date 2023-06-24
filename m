From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.nxt-python: add changelog to meta
Date: Sat, 24 Jun 2023 17:21:22 +0000
Message-ID: <239618.patch.8ca4d1baa69d@nixpkgs.nixlore.dev>
In-Reply-To: <239618@nixpkgs.nixlore.dev>
References: <239618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239618/commits/8ca4d1baa69dccc12a394e5aaeabd45406e4e85b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nxt-python/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/nxt-python/default.nix b/pkgs/development/python-modules/nxt-python/default.nix
index 32c07360b522..b26cd1ed4185 100644
--- a/pkgs/development/python-modules/nxt-python/default.nix
+++ b/pkgs/development/python-modules/nxt-python/default.nix
@@ -24,6 +24,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python driver/interface for Lego Mindstorms NXT robot";
     homepage = "https://github.com/schodet/nxt-python";
+    changelog = "https://github.com/schodet/nxt-python/releases/tag/${version}";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ ibizaman ];
   };
