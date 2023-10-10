From: "Arjun31415" <arjunp0710@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: 0.21.993 -> 0.21.1
Date: Tue, 10 Oct 2023 12:35:32 +0000
Message-ID: <260206.patch.fdbc65e14dc9@nixpkgs.nixlore.dev>
In-Reply-To: <260206@nixpkgs.nixlore.dev>
References: <260206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260206/commits/fdbc65e14dc9ffe52bba79ed7d2671a482868747
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index 057942259282..7fcad0a516e0 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule rec {
   pname = "jackett";
-  version = "0.21.993";
+  version = "0.21.1000";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    hash = "sha512-LpP4BH0EJxjy4pDYpIGs9l2obxfFMLMsTEn3weJPnPRgeeAlavkACCymQxrpfG3aP1oPbaZRn6Zs/9dyohV3kQ==";
+    hash = "sha512-1L9GKcZqk698gziitVbOFPRI/8/83wnFc+GdMqxt03WgRJ/hVKY+g7gIdJ0AkinBY1awRe4pcKdtR+OOPjgr8A==";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
