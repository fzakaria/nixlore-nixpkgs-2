From: "Adam Rabjerg" <rabjerg@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fritzing: added meta.Program
Date: Mon, 15 May 2023 15:31:30 +0000
Message-ID: <232059.patch.06e2ae9cda40@nixpkgs.nixlore.dev>
In-Reply-To: <232059@nixpkgs.nixlore.dev>
References: <232059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232059/commits/06e2ae9cda40ecf87db0c8ffdf2082fdc6ca035e
X-GitHub-Login: B1-Rabjerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added meta.Program as package name is "fritzing" but binary name is "Fritzing".
---
 pkgs/applications/science/electronics/fritzing/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/electronics/fritzing/default.nix b/pkgs/applications/science/electronics/fritzing/default.nix
index fdda4b2b0af2..19ff89a4a0ca 100644
--- a/pkgs/applications/science/electronics/fritzing/default.nix
+++ b/pkgs/applications/science/electronics/fritzing/default.nix
@@ -82,4 +82,5 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ robberer muscaln ];
     platforms = platforms.linux;
   };
+  Program = "Fritzing";
 }
