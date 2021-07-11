From: "Ilan Joselevich" <56614642+Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fdroidserver: remove uneeded pyasn1-modules
Date: Sun, 11 Jul 2021 11:56:07 +0000
Message-ID: <129931.patch.8e8d444239b2@nixpkgs.nixlore.dev>
In-Reply-To: <129931@nixpkgs.nixlore.dev>
References: <129931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129931/commits/8e8d444239b2e0c2bbeced55442f2fe89c9295da
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/fdroidserver/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
index 4e0ae856979c..4749884edbb2 100644
--- a/pkgs/development/tools/fdroidserver/default.nix
+++ b/pkgs/development/tools/fdroidserver/default.nix
@@ -41,7 +41,6 @@ python.pkgs.buildPythonApplication rec {
     paramiko
     pillow
     pyasn1
-    pyasn1-modules
     python-vagrant
     pyyaml
     qrcode
