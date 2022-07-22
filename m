From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/tools/hclfmt/default.nix
Date: Fri, 22 Jul 2022 13:56:01 +0000
Message-ID: <182472.patch.d4f4d3f1cffd@nixpkgs.nixlore.dev>
In-Reply-To: <182472@nixpkgs.nixlore.dev>
References: <182472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182472/commits/d4f4d3f1cffd1c02343879b4fb4556d27b85583a
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Winter <winter@winter.cafe>
---
 pkgs/development/tools/hclfmt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/hclfmt/default.nix b/pkgs/development/tools/hclfmt/default.nix
index 75d7ac3bd46b..2a74a7b9f43e 100644
--- a/pkgs/development/tools/hclfmt/default.nix
+++ b/pkgs/development/tools/hclfmt/default.nix
@@ -1,4 +1,5 @@
 { lib, buildGoModule, fetchFromGitHub }:
+
 buildGoModule rec {
   pname = "hclfmt";
   version = "2.12.0";
