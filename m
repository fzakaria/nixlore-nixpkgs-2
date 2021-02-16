From: "Tim Steinbach" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/development/python-modules/protobuf3-to-dict/default.nix
Date: Tue, 16 Feb 2021 20:56:57 +0000
Message-ID: <113338.patch.818820a2f1b8@nixpkgs.nixlore.dev>
In-Reply-To: <113338@nixpkgs.nixlore.dev>
References: <113338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113338/commits/818820a2f1b8500954d4632b8b16b31f84fdca57
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/protobuf3-to-dict/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/protobuf3-to-dict/default.nix b/pkgs/development/python-modules/protobuf3-to-dict/default.nix
index 008d9a600247..ffc21c1428fe 100644
--- a/pkgs/development/python-modules/protobuf3-to-dict/default.nix
+++ b/pkgs/development/python-modules/protobuf3-to-dict/default.nix
@@ -16,8 +16,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ protobuf six ];
 
   meta = with lib; {
-    description =
-      "A teeny Python library for creating Python dicts from protocol buffers and the reverse";
+    description = "A teeny Python library for creating Python dicts from protocol buffers and the reverse";
     homepage = "https://github.com/kaporzhu/protobuf-to-dict";
     license = licenses.publicDomain;
     maintainers = with maintainers; [ nequissimus ];
