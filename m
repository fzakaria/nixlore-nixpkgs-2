From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] clean up
Date: Sun, 28 Aug 2022 09:16:26 +0000
Message-ID: <188584.patch.65a23f12d5ad@nixpkgs.nixlore.dev>
In-Reply-To: <188584@nixpkgs.nixlore.dev>
References: <188584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188584/commits/65a23f12d5adc6c1eb80ea60a62cabbe124c4dfb
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/ferretdb/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/nosql/ferretdb/default.nix b/pkgs/servers/nosql/ferretdb/default.nix
index ac958c48f902..edf8350e6c52 100644
--- a/pkgs/servers/nosql/ferretdb/default.nix
+++ b/pkgs/servers/nosql/ferretdb/default.nix
@@ -1,8 +1,6 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
-, git
-, tree
 }:
 buildGoModule rec {
   pname = "FerretDB";
