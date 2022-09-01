From: "MatthewCroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/admin/auth0-cli/default.nix
Date: Thu, 01 Sep 2022 19:02:02 +0000
Message-ID: <189335.patch.ba5e017463b2@nixpkgs.nixlore.dev>
In-Reply-To: <189335@nixpkgs.nixlore.dev>
References: <189335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189335/commits/ba5e017463b21e3cf3bf019fba327c6105b6fb98
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Azat Bahawi <azat+github@bahawi.net>
---
 pkgs/tools/admin/auth0-cli/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/admin/auth0-cli/default.nix b/pkgs/tools/admin/auth0-cli/default.nix
index 5c5399488294..98bdf82e0ad9 100644
--- a/pkgs/tools/admin/auth0-cli/default.nix
+++ b/pkgs/tools/admin/auth0-cli/default.nix
@@ -16,6 +16,7 @@ buildGoModule rec {
   ldflags = [
     "-s" "-w"
     "-X github.com/auth0/auth0-cli/internal/buildinfo.Version=v${version}"
+    "-X github.com/auth0/auth0-cli/internal/buildinfo.Revision=0000000"
   ];
 
   preCheck = ''
