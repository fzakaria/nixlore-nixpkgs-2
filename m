From: "Peter Hebden" <peterhebden6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gex: add piturnah as maintainer
Date: Tue, 11 Jul 2023 03:38:36 +0000
Message-ID: <242765.patch.08f19df3e79d@nixpkgs.nixlore.dev>
In-Reply-To: <242765@nixpkgs.nixlore.dev>
References: <242765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242765/commits/08f19df3e79d822bac929bb64a764763ca23804c
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes #241326
---
 pkgs/applications/version-management/gex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gex/default.nix b/pkgs/applications/version-management/gex/default.nix
index c2866e536750..4675b22a6192 100644
--- a/pkgs/applications/version-management/gex/default.nix
+++ b/pkgs/applications/version-management/gex/default.nix
@@ -27,6 +27,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/Piturnah/gex";
     changelog = "https://github.com/Piturnah/gex/releases/tag/${src.rev}";
     license = with licenses; [ asl20 /* or */ mit ];
-    maintainers = with maintainers; [ azd325 evanrichter ];
+    maintainers = with maintainers; [ azd325 evanrichter piturnah ];
   };
 }
