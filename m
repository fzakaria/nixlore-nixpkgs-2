From: "Andrei Boar" <zuzuleinen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] Update pkgs/development/tools/build-managers/bob/default.nix
Date: Mon, 05 Sep 2022 09:55:09 +0000
Message-ID: <189832.patch.b92777963522@nixpkgs.nixlore.dev>
In-Reply-To: <189832@nixpkgs.nixlore.dev>
References: <189832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189832/commits/b92777963522aa0b78aa4a9305ddeb95355b7092
X-GitHub-Login: zuzuleinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mostly Void <dit7ya@users.noreply.github.com>
---
 pkgs/development/tools/build-managers/bob/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/build-managers/bob/default.nix b/pkgs/development/tools/build-managers/bob/default.nix
index 084bb4431f08..8b53170579c5 100644
--- a/pkgs/development/tools/build-managers/bob/default.nix
+++ b/pkgs/development/tools/build-managers/bob/default.nix
@@ -8,6 +8,7 @@ buildGoModule rec {
     owner = "benchkram";
     repo = pname;
     rev = "${version}";
+    rev = version;
     sha256 = "sha256-JG1fysCqqd/MwpNhKJwLr4cTGq4/88f9OMMapb+r3bc=";
   };
 
