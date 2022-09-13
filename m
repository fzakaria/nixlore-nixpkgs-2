From: "Albin Parou" <fumesover@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update pkgs/applications/misc/restish/default.nix
Date: Tue, 13 Sep 2022 17:24:44 +0000
Message-ID: <191094.patch.2df1e9044060@nixpkgs.nixlore.dev>
In-Reply-To: <191094@nixpkgs.nixlore.dev>
References: <191094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191094/commits/2df1e9044060ff0df8ef25ebacc7a14c4b7011bd
X-GitHub-Login: Fumesover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/applications/misc/restish/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/restish/default.nix b/pkgs/applications/misc/restish/default.nix
index e7ab59bf9ee2..f4f8a07ea7ef 100644
--- a/pkgs/applications/misc/restish/default.nix
+++ b/pkgs/applications/misc/restish/default.nix
@@ -14,7 +14,7 @@ buildGoModule rec {
     hash = "sha256-AzZwu9NjRRxBu4RCa8Pzi4yg6g1SIiE8V1VC2SqLiKk=";
   };
 
-  vendorSha256 = "sha256-NT928HSXWbxeyT4uunKKTjIsIAGTQtZUFh26WA/wH8Q=";
+  vendorHash = "sha256-NT928HSXWbxeyT4uunKKTjIsIAGTQtZUFh26WA/wH8Q=";
 
   preCheck = ''
     export HOME=$(mktemp -d)
