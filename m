From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pango: add meta.changelog
Date: Wed, 09 Mar 2022 23:30:22 +0000
Message-ID: <163517.patch.b9d521ebe520@nixpkgs.nixlore.dev>
In-Reply-To: <163517@nixpkgs.nixlore.dev>
References: <163517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163517/commits/b9d521ebe520df3ac2c01bd670f488a764b0da51
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pango/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index a2c9271e7d74..8d8cbf70b4e4 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -105,6 +105,7 @@ stdenv.mkDerivation rec {
     '';
 
     homepage = "https://www.pango.org/";
+    changelog = "https://gitlab.gnome.org/GNOME/pango/-/blob/${version}/NEWS";
     license = licenses.lgpl2Plus;
 
     maintainers = with maintainers; [ raskin ] ++ teams.gnome.members;
