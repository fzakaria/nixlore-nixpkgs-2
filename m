From: "matdsoupe" <matheus_pessanha2001@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] update `earthly` maintainers and licenses list
Date: Thu, 19 Aug 2021 21:20:06 +0000
Message-ID: <134882.patch.59a3a86d64b9@nixpkgs.nixlore.dev>
In-Reply-To: <134882@nixpkgs.nixlore.dev>
References: <134882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134882/commits/59a3a86d64b9b7dccc7ad1f561eca7affdc2a074
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/earthly/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/earthly/default.nix b/pkgs/development/tools/earthly/default.nix
index ea8296b49f21..e73008d02da1 100644
--- a/pkgs/development/tools/earthly/default.nix
+++ b/pkgs/development/tools/earthly/default.nix
@@ -35,7 +35,7 @@ buildGoModule rec {
     description = "Build automation for the container era";
     homepage = "https://earthly.dev/";
     changelog = "https://github.com/earthly/earthly/releases/tag/v${version}";
-    license = licenses.bsl11;
-    maintainers = with maintainers; [ mdsp ];
+    license = with licenses; [ bsl11 mpl20 ];
+    maintainers = with maintainers; [ matdsoupe ];
   };
 }
