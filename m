From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] uri: mark broken for x86_64
Date: Mon, 30 May 2022 20:41:42 +0000
Message-ID: <175520.patch.3facee7d496a@nixpkgs.nixlore.dev>
In-Reply-To: <175520@nixpkgs.nixlore.dev>
References: <175520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175520/commits/3facee7d496aecdadf154462141f1c3011a9535b
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/uri/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/uri/default.nix b/pkgs/development/libraries/uri/default.nix
index 980d073f1281..4b8883a9e09b 100644
--- a/pkgs/development/libraries/uri/default.nix
+++ b/pkgs/development/libraries/uri/default.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
+    broken = stdenv.isx86_64;
     description = "C++ URI library";
     homepage = "https://cpp-netlib.org";
     license = lib.licenses.boost;
