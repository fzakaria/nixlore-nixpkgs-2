From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yarn2nix-moretea: use HEAD instead of master for github
Date: Fri, 27 Jan 2023 11:35:47 +0000
Message-ID: <212942.patch.871baa270de9@nixpkgs.nixlore.dev>
In-Reply-To: <212942@nixpkgs.nixlore.dev>
References: <212942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212942/commits/871baa270de910b198837b2d6505fc635596767b
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
index 7d0e1eb65eaf..a8e18ac3dad1 100644
--- a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
+++ b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
@@ -136,7 +136,7 @@ function fetchLockedDep(builtinFetchGit) {
         fileName,
         `${githubUrl}.git`,
         githubRev,
-        branch || "master",
+        branch || "HEAD",
         builtinFetchGit
       );
     }
