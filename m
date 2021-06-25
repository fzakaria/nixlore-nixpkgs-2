From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] why3: use GTK3
Date: Fri, 25 Jun 2021 06:57:17 +0000
Message-ID: <128073.patch.afd5004ffa69@nixpkgs.nixlore.dev>
In-Reply-To: <128073@nixpkgs.nixlore.dev>
References: <128073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128073/commits/afd5004ffa6936c575419f26fa12a20c9f434498
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/why3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/why3/default.nix b/pkgs/applications/science/logic/why3/default.nix
index f46838c3b07b..924ff3fd9fd2 100644
--- a/pkgs/applications/science/logic/why3/default.nix
+++ b/pkgs/applications/science/logic/why3/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
     # Documentation
     rubber hevea
     # GUI
-    lablgtk
+    lablgtk3-sourceview3
     # WebIDE
     js_of_ocaml js_of_ocaml-ppx
     # S-expression output for why3pp
