From: "Nilstrieb" <48135649+Nilstrieb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mold: Add meta.mainProgram entry
Date: Fri, 29 Sep 2023 16:36:15 +0000
Message-ID: <258059.patch.67e05d189128@nixpkgs.nixlore.dev>
In-Reply-To: <258059@nixpkgs.nixlore.dev>
References: <258059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258059/commits/67e05d189128bfc6e3ab49aa962b5bfa592ee22e
X-GitHub-Login: Noratrieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mold/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
index 18007e302a0d..4ba0bfdd2a7c 100644
--- a/pkgs/development/tools/mold/default.nix
+++ b/pkgs/development/tools/mold/default.nix
@@ -59,6 +59,7 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/rui314/mold/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ azahi nitsky paveloom ];
+    mainProgram = "mold";
     platforms = platforms.unix;
   };
 }
