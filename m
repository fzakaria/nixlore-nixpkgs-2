From: "max-amb" <max_a@e.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwg-look: updated repo argument to string literal
Date: Sun, 10 Sep 2023 11:57:05 +0000
Message-ID: <254385.patch.b9e8491c8436@nixpkgs.nixlore.dev>
In-Reply-To: <254385@nixpkgs.nixlore.dev>
References: <254385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254385/commits/b9e8491c8436f78f9f334c8d25ddb6440f50e35f
X-GitHub-Login: max-amb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nwg-look/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/nwg-look/default.nix b/pkgs/applications/misc/nwg-look/default.nix
index 21b5a7a83324..864e94d4e07f 100644
--- a/pkgs/applications/misc/nwg-look/default.nix
+++ b/pkgs/applications/misc/nwg-look/default.nix
@@ -19,7 +19,7 @@ buildGoModule rec {
 
   src = fetchFromGitHub {
     owner = "nwg-piotr";
-    repo = pname;
+    repo = "nwg-look";
     rev = "v${version}";
     hash = "sha256-wUI58qYkVYgES87HQ4octciDlOJ10oJldbUkFgxRUd4=";
   };
