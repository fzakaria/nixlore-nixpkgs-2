From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] team-list: remove OCaml team
Date: Sun, 26 Mar 2023 23:13:04 +0000
Message-ID: <223314.patch.f051ea371f7e@nixpkgs.nixlore.dev>
In-Reply-To: <223314@nixpkgs.nixlore.dev>
References: <223314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223314/commits/f051ea371f7e0ce8705c9434ef326ddd40c5970c
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 3450e141e4ca..2201fc7f76bc 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -568,14 +568,6 @@ with lib.maintainers; {
     shortName = "Numtide team";
   };
 
-  ocaml = {
-    members = [
-      alizter
-    ];
-    scope = "Maintain the OCaml ecosystem.";
-    shortName = "OCaml";
-  };
-
   openstack = {
     members = [
       emilytrau
