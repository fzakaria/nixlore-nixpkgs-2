From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2022-02-09 -> 2022-02-10
Date: Fri, 11 Feb 2022 15:22:15 +0000
Message-ID: <159263.patch.247fe38a2f3f@nixpkgs.nixlore.dev>
In-Reply-To: <159263@nixpkgs.nixlore.dev>
References: <159263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159263/commits/247fe38a2f3f521a6fa07718cb0b723a21f46f86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/exploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/exploitdb/default.nix b/pkgs/tools/security/exploitdb/default.nix
index 35ccbec9ea4a..e56b7ae22583 100644
--- a/pkgs/tools/security/exploitdb/default.nix
+++ b/pkgs/tools/security/exploitdb/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "exploitdb";
-  version = "2022-02-09";
+  version = "2022-02-10";
 
   src = fetchFromGitHub {
     owner = "offensive-security";
     repo = pname;
     rev = version;
-    sha256 = "sha256-+E8MmkXnynCudGfKnCa6usmyPVM+y6kRB8eAm4F9glY=";
+    sha256 = "sha256-9IiF+riusGUuETnzkK9gocQXrjAGY52AvSFOUxjjtWQ=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
