From: "uniquepointer" <71751817+uniquepointer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/editors/your-editor/default.nix
Date: Tue, 09 Nov 2021 20:01:58 +0000
Message-ID: <145241.patch.c23ce426e1e8@nixpkgs.nixlore.dev>
In-Reply-To: <145241@nixpkgs.nixlore.dev>
References: <145241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145241/commits/c23ce426e1e8ecb761cf6e5ce80a12e794334fa1
X-GitHub-Login: uniquepointer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: figsoda <figsoda@pm.me>
---
 pkgs/applications/editors/your-editor/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/your-editor/default.nix b/pkgs/applications/editors/your-editor/default.nix
index 4d444e692291..dd3bde160c37 100644
--- a/pkgs/applications/editors/your-editor/default.nix
+++ b/pkgs/applications/editors/your-editor/default.nix
@@ -9,7 +9,6 @@ stdenv.mkDerivation rec {
     repo = "yed";
     rev = "6cdd99fe1359899b26d8967bd376fd5caa5451eb";
     sha256 = "0XECSolW/xPXd1v3sv9HbJMWuHGnwCOwmHoPNCUsE+w=";
-
   };
 
   installPhase = ''
