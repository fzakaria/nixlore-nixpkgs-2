From: =?utf-8?q?Mustafa_=C3=87al=C4=B1=C5=9Fkan?= <muscaln@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] xfce.exo: 4.16.4 -> 4.18.0
Date: Thu, 15 Dec 2022 17:46:03 +0000
Message-ID: <206282.patch.44e238e2fdef@nixpkgs.nixlore.dev>
In-Reply-To: <206282@nixpkgs.nixlore.dev>
References: <206282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206282/commits/44e238e2fdefcc14380cde5fdb08298c8419b9fe
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/core/exo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/core/exo/default.nix b/pkgs/desktops/xfce/core/exo/default.nix
index 27a5041eac02..bb8a846c5009 100644
--- a/pkgs/desktops/xfce/core/exo/default.nix
+++ b/pkgs/desktops/xfce/core/exo/default.nix
@@ -4,9 +4,9 @@
 mkXfceDerivation {
   category = "xfce";
   pname = "exo";
-  version = "4.16.4";
+  version = "4.18.0";
 
-  sha256 = "sha256-/BKgQYmDaiptzlTTFqDm2aHykTCHm4MIvWnjxKYi6Es=";
+  sha256 = "sha256-oWlKeUD1v2qqb8vY+2Cu9VJ1iThFPVboP12m/ob5KSQ=";
 
   nativeBuildInputs = [
     libxslt
