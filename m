From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] try with configd
Date: Sat, 06 Aug 2022 01:21:28 +0000
Message-ID: <185336.patch.3c64e0ccbf8e@nixpkgs.nixlore.dev>
In-Reply-To: <185336@nixpkgs.nixlore.dev>
References: <185336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185336/commits/3c64e0ccbf8e2676ee40ffc49b549b57094d9f86
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 41715cd2d006..f63763d48378 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -217,7 +217,7 @@ in {
     ncurses = null;
     gdbm = null;
     sqlite = null;
-    configd = null;
+    inherit (darwin) configd;
     tzdata = null;
     libffi = pkgs.libffiBoot; # without test suite
     stripConfig = true;
