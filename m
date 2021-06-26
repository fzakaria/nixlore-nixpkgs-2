From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cantata: 2.4.2 -> 2021-06-14
Date: Sat, 26 Jun 2021 23:30:48 +0000
Message-ID: <128261.patch.efeb1ba31621@nixpkgs.nixlore.dev>
In-Reply-To: <128261@nixpkgs.nixlore.dev>
References: <128261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128261/commits/efeb1ba31621d32e27ec85cb36617253215bfaff
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cantata/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/cantata/default.nix b/pkgs/applications/audio/cantata/default.nix
index 45482c4de007..dda64edcca1b 100644
--- a/pkgs/applications/audio/cantata/default.nix
+++ b/pkgs/applications/audio/cantata/default.nix
@@ -78,13 +78,13 @@ let
 in
 mkDerivation rec {
   pname = "cantata";
-  version = "2.4.2";
+  version = "unstable-2021-06-14";
 
   src = fetchFromGitHub {
     owner = "CDrummond";
     repo = "cantata";
-    rev = "v${version}";
-    sha256 = "15qfx9bpfdplxxs08inwf2j8kvf7g5cln5sv1wj1l2l41vbf1mjr";
+    rev = "b5775c77578ea147b327fc6076751a392c8e27b1";
+    sha256 = "fkYxoPGfjk0wnvVEJmIps0k+C0BZ1HzDkJurzk7ObWs=";
   };
 
   patches = [
