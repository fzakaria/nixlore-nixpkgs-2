From: "upkeep-bot" <foo@bar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: 1.58.0 -> 1.58.1
Date: Wed, 14 Jul 2021 00:27:07 +0000
Message-ID: <130144.patch.62c1c1156496@nixpkgs.nixlore.dev>
In-Reply-To: <130144@nixpkgs.nixlore.dev>
References: <130144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130144/commits/62c1c11564960515287c62198b66f74bb8b45429
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscode.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index e9dc88376bcb..a820f7280a21 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -14,17 +14,17 @@ let
   archive_fmt = if stdenv.isDarwin then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "06as63444m2036vk4180dfpavmp9l07qc1jfc4gg86j0apdxr6sh";
-    x86_64-darwin = "0dxchqwk3flv2cr542y1l7c06lak9zzj09f2kljsan6gs6zbls2b";
-    aarch64-linux = "0pdbganyc59mll3232b26cc6fi8a8kpvjm5qky4qr4pk4jsj2r6q";
-    aarch64-darwin = "00pax1hakj5l21j7fm1b05s8kkfnbvgfs9h7f27ad379n6482gxl";
-    armv7l-linux = "1g63xh3k1nm8kls674qavmyl7csb3m4d7ywc0512far76lw39rvr";
+    x86_64-linux = "1879r3kfmvldlcb9hhrh2s77ack750hrdvhx78bryf8xcknnij7n";
+    x86_64-darwin = "04v7naackdp56j4y0n0hwq4073pjsmxbg4fhfg801iaw2q5277cs";
+    aarch64-linux = "1zxwzgg42markbzrwq2mnr1p6w5zq5wzynz6f8hj0ihp5cvbs1qc";
+    aarch64-darwin = "1c0q2dsdrgdjx0gmcvf3lsz5w03316n46yzcm9kbv3lm8wwz1zhb";
+    armv7l-linux = "1v2nnglswi7wqak62i4pamsf35k1ny12x61s06c63q5cqwhwz87k";
   }.${system};
 in
   callPackage ./generic.nix rec {
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.58.0";
+    version = "1.58.1";
     pname = "vscode";
 
     sourceExecutableName = "code";
