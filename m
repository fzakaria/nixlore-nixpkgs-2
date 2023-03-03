From: =?utf-8?q?Batuhan_Apayd=C4=B1n?= <batuhan.apaydin@trendyol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rekor: add developer-guy to maintainers list
Date: Fri, 03 Mar 2023 19:58:22 +0000
Message-ID: <219397.patch.004d858df899@nixpkgs.nixlore.dev>
In-Reply-To: <219397@nixpkgs.nixlore.dev>
References: <219397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219397/commits/004d858df899a7096f508dc7d76649f96b01577e
X-GitHub-Login: developer-guy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Batuhan Apaydın <batuhan.apaydin@trendyol.com>
---
 pkgs/tools/security/rekor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/rekor/default.nix b/pkgs/tools/security/rekor/default.nix
index e367314ba19b..6fadf0c8f361 100644
--- a/pkgs/tools/security/rekor/default.nix
+++ b/pkgs/tools/security/rekor/default.nix
@@ -54,7 +54,7 @@ let
         homepage = "https://github.com/sigstore/rekor";
         changelog = "https://github.com/sigstore/rekor/releases/tag/v${version}";
         license = licenses.asl20;
-        maintainers = with maintainers; [ lesuisse jk ];
+        maintainers = with maintainers; [ lesuisse jk developer-guy ];
       };
     };
 in {
