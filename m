From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paperless-ngx: add leona as maintainer
Date: Tue, 27 Jun 2023 23:47:55 +0000
Message-ID: <240226.patch.379ac20fdac4@nixpkgs.nixlore.dev>
In-Reply-To: <240226@nixpkgs.nixlore.dev>
References: <240226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240226/commits/379ac20fdac4067e21320c1fbad7091c81808909
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/paperless-ngx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
index 1993a2895e36..2f77951980f5 100644
--- a/pkgs/applications/office/paperless-ngx/default.nix
+++ b/pkgs/applications/office/paperless-ngx/default.nix
@@ -289,6 +289,6 @@ python.pkgs.buildPythonApplication rec {
     changelog = "https://github.com/paperless-ngx/paperless-ngx/releases/tag/v${version}";
     license = licenses.gpl3Only;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ lukegb gador erikarvstedt ];
+    maintainers = with maintainers; [ lukegb gador erikarvstedt leona ];
   };
 }
