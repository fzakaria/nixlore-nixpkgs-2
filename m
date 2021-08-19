From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] earthly: remove maintainer
Date: Thu, 19 Aug 2021 20:49:42 +0000
Message-ID: <134879.patch.ad8c6f319060@nixpkgs.nixlore.dev>
In-Reply-To: <134879@nixpkgs.nixlore.dev>
References: <134879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134879/commits/ad8c6f319060a28ac5e9d443d08bd0afb3cfa4f7
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maintainer seems to be gone from GitHub. Closes #131308.
---
 pkgs/development/tools/earthly/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/earthly/default.nix b/pkgs/development/tools/earthly/default.nix
index ea8296b49f21..63d789276b1c 100644
--- a/pkgs/development/tools/earthly/default.nix
+++ b/pkgs/development/tools/earthly/default.nix
@@ -36,6 +36,6 @@ buildGoModule rec {
     homepage = "https://earthly.dev/";
     changelog = "https://github.com/earthly/earthly/releases/tag/v${version}";
     license = licenses.bsl11;
-    maintainers = with maintainers; [ mdsp ];
+    maintainers = with maintainers; [ ];
   };
 }
