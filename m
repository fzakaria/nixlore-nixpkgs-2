From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] archiver: 3.3.1 -> 3.3.2
Date: Thu, 05 Nov 2020 04:57:04 +0000
Message-ID: <102860.patch.70caff10975d@nixpkgs.nixlore.dev>
In-Reply-To: <102860@nixpkgs.nixlore.dev>
References: <102860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102860/commits/70caff10975df1492a7502fd16ad6d99844b0df2
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mholt/archiver/releases/tag/v3.3.2
(cherry picked from commit e1d0f3ceb5d16a38e157335142eba4934e8ce79b)
---
 pkgs/applications/misc/archiver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/archiver/default.nix b/pkgs/applications/misc/archiver/default.nix
index cfd8d1993a90..fed1dc48470e 100644
--- a/pkgs/applications/misc/archiver/default.nix
+++ b/pkgs/applications/misc/archiver/default.nix
@@ -5,13 +5,13 @@
 
 buildGoModule rec {
   pname = "archiver";
-  version = "3.3.1";
+  version = "3.3.2";
 
   src = fetchFromGitHub {
     owner = "mholt";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1izr9znw3mbqpg85qkl1pad5hash531h3dpwbji5w2af2i6x4ga3";
+    sha256 = "1fi86g27c660g3mv9c5rfm0mmvh5q08704c19xnvrpwlg65glqrz";
   };
 
   vendorSha256 = "1rqhra3rfarq8f750zszkrm0jcsxa4sjbfpmcdlj5z000df699zq";
