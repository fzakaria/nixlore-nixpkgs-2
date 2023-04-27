From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libwmf: 0.2.12 -> 0.2.13
Date: Thu, 27 Apr 2023 14:21:16 +0000
Message-ID: <228537.patch.772b06df7c4f@nixpkgs.nixlore.dev>
In-Reply-To: <228537@nixpkgs.nixlore.dev>
References: <228537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228537/commits/772b06df7c4f9c42a2b3b0bf2eb77159b93ad3c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libwmf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libwmf/default.nix b/pkgs/development/libraries/libwmf/default.nix
index e6d598b54bac..b42e09894db8 100644
--- a/pkgs/development/libraries/libwmf/default.nix
+++ b/pkgs/development/libraries/libwmf/default.nix
@@ -4,7 +4,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libwmf";
-  version = "0.2.12";
+  version = "0.2.13";
 
   outputs = [ "out" "dev" ];
 
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     owner = "caolanm";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0i2w5hg8mbgmgabxyd48qp1gx2mhk33hgr3jqvg72k0nhkd2jhf6";
+    sha256 = "sha256-vffohx57OvQKu8DfNXNBm9bPsA8KgkQWs/3mmFn7L6M=";
   };
 
   nativeBuildInputs = [ pkg-config ];
