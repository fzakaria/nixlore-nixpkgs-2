From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agi: 2.1.0-dev-20210820 -> 2.1.0-dev-20210902
Date: Mon, 06 Sep 2021 00:40:24 +0000
Message-ID: <136824.patch.7dae2095e299@nixpkgs.nixlore.dev>
In-Reply-To: <136824@nixpkgs.nixlore.dev>
References: <136824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136824/commits/7dae2095e299a46192257ea2d684820bfc9e3b14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/agi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/agi/default.nix b/pkgs/tools/graphics/agi/default.nix
index 7aaf28764d2b..b614adfffd42 100644
--- a/pkgs/tools/graphics/agi/default.nix
+++ b/pkgs/tools/graphics/agi/default.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "agi";
-  version = "2.1.0-dev-20210820";
+  version = "2.1.0-dev-20210902";
 
   src = fetchzip {
     url = "https://github.com/google/agi-dev-releases/releases/download/v${version}/agi-${version}-linux.zip";
-    sha256 = "sha256-XsjWrih+8D3z1I41N5ZoLar/+5FV9mPN9aMbyZK2m/0=";
+    sha256 = "sha256-jXKs2ZF9iZuhcqgnnnSJz6IodsiUEqf0DZCoXjQIYmA=";
   };
 
   nativeBuildInputs = [
