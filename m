From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscodium: 1.73.1.22314 -> 1.74.0.22342
Date: Sun, 11 Dec 2022 19:59:57 +0000
Message-ID: <205672.patch.48fb3b68de07@nixpkgs.nixlore.dev>
In-Reply-To: <205672@nixpkgs.nixlore.dev>
References: <205672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205672/commits/48fb3b68de07389a2b3c16a4f9a4717e2630e982
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscodium.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index fcf6dea5e147..fc7cc832cf28 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -15,11 +15,11 @@ let
   archive_fmt = if stdenv.isDarwin then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "09ymqhg10flv3w38cb3fhrf5fvxz6aa12y75i009j01rjckvsymr";
-    x86_64-darwin = "0kd9a8vk4ddp78m0y1fbzbpgpr5rwhxnfbg52wvky0grl58dh6v6";
-    aarch64-linux = "17hwxwvvl3vy2s6wl1n2qkkdhlrf40z8wy0r5jhqrni79f6drkjz";
-    aarch64-darwin = "1skgnn6rq0rkhj98q8y19cyyllk8xa1752lwn4qcgi568anap1lw";
-    armv7l-linux = "0drz8kigjl82m3hfkpbqnmymy6fpgwmgbpkdwl2jkbl81iijvxvp";
+    x86_64-linux = "10qqsw5insx0sn0qhs66mjp02jk9s0ljhqlbaw0g0wcgfz2b6p9n";
+    x86_64-darwin = "00x12ism6cvlarmj6hhds5kqmvmjpwjld13c8k88cv7dp1zjjgml";
+    aarch64-linux = "16yp9fw9wjdgsz3450j4mwgcn8zxrkhxvvln2zgpwfmkdlsjqw11";
+    aarch64-darwin = "1wsv6dviy69fcy73mj6ajzs42fab5x7nv4x6l3yyyl3rjj1nqhyj";
+    armv7l-linux = "0jw79792bv9jkxj2aalzsgniv63c0nb0a8r9l3jm3w5zn2z150d1";
   }.${system} or throwSystem;
 
   sourceRoot = if stdenv.isDarwin then "" else ".";
@@ -29,7 +29,7 @@ in
 
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.73.1.22314";
+    version = "1.74.0.22342";
     pname = "vscodium";
 
     executableName = "codium";
