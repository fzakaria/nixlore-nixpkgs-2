From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2021-06-23 -> 2021-06-24
Date: Fri, 25 Jun 2021 20:22:35 +0000
Message-ID: <128138.patch.2033cad4e69b@nixpkgs.nixlore.dev>
In-Reply-To: <128138@nixpkgs.nixlore.dev>
References: <128138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128138/commits/2033cad4e69b262161cb65c698dc1b6de96c5591
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/exploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/exploitdb/default.nix b/pkgs/tools/security/exploitdb/default.nix
index 0e73ac2325ed..f0489deedb69 100644
--- a/pkgs/tools/security/exploitdb/default.nix
+++ b/pkgs/tools/security/exploitdb/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "exploitdb";
-  version = "2021-06-23";
+  version = "2021-06-24";
 
   src = fetchFromGitHub {
     owner = "offensive-security";
     repo = pname;
     rev = version;
-    sha256 = "15gxxs5wjxvcjh5q9h17p163byzl33zg5yjlay1f1n2ng8nypygi";
+    sha256 = "sha256-7KmHb52hFhMDkpLniVNC8lR6w787dWzoWmSRW7rAl7w=";
   };
 
   installPhase = ''
