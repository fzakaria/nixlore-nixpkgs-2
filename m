From: "matdsoupe" <matheus_pessanha2001@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix: remove unused earthly license
Date: Thu, 19 Aug 2021 21:20:07 +0000
Message-ID: <134882.patch.36c02c2e5ec0@nixpkgs.nixlore.dev>
In-Reply-To: <134882@nixpkgs.nixlore.dev>
References: <134882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134882/commits/36c02c2e5ec0f9369f88cc8d9aeefef6aa4ebf34
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/earthly/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/earthly/default.nix b/pkgs/development/tools/earthly/default.nix
index e73008d02da1..1d66e059a72d 100644
--- a/pkgs/development/tools/earthly/default.nix
+++ b/pkgs/development/tools/earthly/default.nix
@@ -35,7 +35,7 @@ buildGoModule rec {
     description = "Build automation for the container era";
     homepage = "https://earthly.dev/";
     changelog = "https://github.com/earthly/earthly/releases/tag/v${version}";
-    license = with licenses; [ bsl11 mpl20 ];
+    license = licenses.bsl11;
     maintainers = with maintainers; [ matdsoupe ];
   };
 }
