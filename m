From: "2gn" <101851090+2gn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/tools/misc/fls/default.nix
Date: Fri, 24 Mar 2023 09:37:45 +0000
Message-ID: <222870.patch.718cf38165a8@nixpkgs.nixlore.dev>
In-Reply-To: <222870@nixpkgs.nixlore.dev>
References: <222870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222870/commits/718cf38165a897fc4e5d0be5e393f2dd1fa3e732
X-GitHub-Login: 2gn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/tools/misc/fls/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/fls/default.nix b/pkgs/tools/misc/fls/default.nix
index cbe82cf44364..9da8ac159547 100644
--- a/pkgs/tools/misc/fls/default.nix
+++ b/pkgs/tools/misc/fls/default.nix
@@ -53,7 +53,6 @@ rustPlatform.buildRustPackage rec {
       experience improvement, I think other projects tell the wrong
       story; modern software does not need to be larger or slower.
     '';
-    changelog = "https://github.com/saethlin/fls/commits/master";
     homepage = "https://github.com/saethlin/fls";
     license = licenses.gpl3;
     maintainers = with maintainers; [ _2gn ];
