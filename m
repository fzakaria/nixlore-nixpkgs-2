From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.types.unspecified: Make name match attribute name again
Date: Sat, 24 Sep 2022 11:30:20 +0000
Message-ID: <192755.patch.43efa4900ccc@nixpkgs.nixlore.dev>
In-Reply-To: <192755@nixpkgs.nixlore.dev>
References: <192755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192755/commits/43efa4900ccc8726528ed35a3f866b4c19721591
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil: This isn't right, the name shouldn't be changed, but instead a description should be added
https://github.com/NixOS/nixpkgs/pull/191353#discussion_r978983401
---
 lib/types.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 3750ba965558..061c17e010bc 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -250,7 +250,8 @@ rec {
     };
 
     unspecified = mkOptionType {
-      name = "unspecified value";
+      name = "unspecified";
+      description = "unspecified value";
       descriptionClass = "noun";
     };
 
