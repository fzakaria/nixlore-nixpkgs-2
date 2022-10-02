From: "Dag Harju" <dagharju@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix correct license
Date: Sun, 02 Oct 2022 22:56:44 +0000
Message-ID: <194130.patch.544812f6bbb2@nixpkgs.nixlore.dev>
In-Reply-To: <194130@nixpkgs.nixlore.dev>
References: <194130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194130/commits/544812f6bbb2c8e2bb292a4bd8329e31ce3919a9
X-GitHub-Login: dag-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/elektroid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/elektroid/default.nix b/pkgs/applications/misc/elektroid/default.nix
index fa82918e8530..b7831435daf6 100644
--- a/pkgs/applications/misc/elektroid/default.nix
+++ b/pkgs/applications/misc/elektroid/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "dagargo";
     repo = pname;
-    rev = "${version}";
+    rev = version;
     sha256 = "sha256-T7jxtmxlFe5WPC2KYDN6jDHwuVkmA6Y/h9qizZFH5rk=";
   };
 
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     description = "Transfer application for Elektron devices";
     homepage = "https://github.com/dagargo/elektroid";
     maintainers = with maintainers; [ dag-h ];
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     platforms = platforms.unix;
   };
 }
