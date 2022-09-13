From: "Albin Parou" <fumesover@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update pkgs/applications/misc/restish/default.nix
Date: Tue, 13 Sep 2022 17:24:43 +0000
Message-ID: <191094.patch.e1c23e5890f9@nixpkgs.nixlore.dev>
In-Reply-To: <191094@nixpkgs.nixlore.dev>
References: <191094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191094/commits/e1c23e5890f93985fc83d0ea50d5fae062a47f93
X-GitHub-Login: Fumesover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/applications/misc/restish/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/restish/default.nix b/pkgs/applications/misc/restish/default.nix
index 80782c0cbc6e..e7ab59bf9ee2 100644
--- a/pkgs/applications/misc/restish/default.nix
+++ b/pkgs/applications/misc/restish/default.nix
@@ -11,7 +11,7 @@ buildGoModule rec {
     rev = "v${version}";
     owner = "danielgtaylor";
     repo = pname;
-    sha256 = "sha256-AzZwu9NjRRxBu4RCa8Pzi4yg6g1SIiE8V1VC2SqLiKk=";
+    hash = "sha256-AzZwu9NjRRxBu4RCa8Pzi4yg6g1SIiE8V1VC2SqLiKk=";
   };
 
   vendorSha256 = "sha256-NT928HSXWbxeyT4uunKKTjIsIAGTQtZUFh26WA/wH8Q=";
