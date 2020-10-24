From: "Alexander Bich" <quyse0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctags: fix sha256
Date: Sat, 24 Oct 2020 19:45:07 +0000
Message-ID: <101590.patch.b3b911e2ba23@nixpkgs.nixlore.dev>
In-Reply-To: <101590@nixpkgs.nixlore.dev>
References: <101590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101590/commits/b3b911e2ba23cdc1dfa64f59a3de659defb25cd3
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/ctags/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/ctags/default.nix b/pkgs/development/tools/misc/ctags/default.nix
index 3adca34a5bbc..3e2f92407396 100644
--- a/pkgs/development/tools/misc/ctags/default.nix
+++ b/pkgs/development/tools/misc/ctags/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
   src = fetchsvn {
     url = "https://svn.code.sf.net/p/ctags/code/trunk";
     rev = revision;
-    sha256 = "0jmbkrmscbl64j71qffcc39x005jrmphx8kirs1g2ws44wil39hf";
+    sha256 = "0g9pgnrawf10c26y0xn832skf2ff30scdk3gj12ky0lhg1sa9bfm";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
