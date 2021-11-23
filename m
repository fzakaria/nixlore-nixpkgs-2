From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] xxh: better description
Date: Tue, 23 Nov 2021 21:32:57 +0000
Message-ID: <147189.patch.6024d6cc6106@nixpkgs.nixlore.dev>
In-Reply-To: <147189@nixpkgs.nixlore.dev>
References: <147189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147189/commits/6024d6cc61064ed231e2b0e89416ec2fe873fc0e
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: legendofmiracles <30902201+legendofmiracles@users.noreply.github.com>
---
 pkgs/tools/networking/xxh/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/xxh/default.nix b/pkgs/tools/networking/xxh/default.nix
index 3cc862cb48ed..0799f8cfe942 100644
--- a/pkgs/tools/networking/xxh/default.nix
+++ b/pkgs/tools/networking/xxh/default.nix
@@ -14,10 +14,9 @@ buildPythonApplication rec{
   propagatedBuildInputs = [ pexpect pyyaml openssh ];
 
   meta = with lib; {
-    description = "Bring your favorite shell wherever you go through the ssh";
+    description = "Bring your favorite shell wherever you go through ssh";
     homepage = "https://github.com/xxh/xxh";
     license = licenses.bsd2;
     maintainers = [ maintainers.pasqui23 ];
   };
-
 }
