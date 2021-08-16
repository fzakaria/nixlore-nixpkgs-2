From: "Arcade Wise" <l3gacy.b3ta@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] gay: refactor for formating
Date: Mon, 16 Aug 2021 23:41:56 +0000
Message-ID: <134375.patch.0d4ed3d9efd0@nixpkgs.nixlore.dev>
In-Reply-To: <134375@nixpkgs.nixlore.dev>
References: <134375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134375/commits/0d4ed3d9efd009ff4a11a333f32c0103d9a32011
X-GitHub-Login: l3gacyb3ta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gay/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/gay/default.nix b/pkgs/tools/misc/gay/default.nix
index b5d7f85c2638..c6816ce78d1f 100644
--- a/pkgs/tools/misc/gay/default.nix
+++ b/pkgs/tools/misc/gay/default.nix
@@ -3,7 +3,7 @@
 buildPythonPackage rec {
   pname = "gay";
   version = "1.2.8";
-  
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "07ay0xjjjrm7qxz4c10s5mn2029rqq4m5ai26ypi5dh91al0g0pz";
