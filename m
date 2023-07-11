From: "Evan Richter" <evanjrichter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gex: remove Br1ght0ne as maintainer
Date: Tue, 11 Jul 2023 03:38:34 +0000
Message-ID: <242765.patch.b724ae4d0c6b@nixpkgs.nixlore.dev>
In-Reply-To: <242765@nixpkgs.nixlore.dev>
References: <242765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242765/commits/b724ae4d0c6bd84f4c962a86b4fd2e57c380a8d4
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gex/default.nix b/pkgs/applications/version-management/gex/default.nix
index d0b0708ad976..c2866e536750 100644
--- a/pkgs/applications/version-management/gex/default.nix
+++ b/pkgs/applications/version-management/gex/default.nix
@@ -27,6 +27,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/Piturnah/gex";
     changelog = "https://github.com/Piturnah/gex/releases/tag/${src.rev}";
     license = with licenses; [ asl20 /* or */ mit ];
-    maintainers = with maintainers; [ azd325 Br1ght0ne evanrichter ];
+    maintainers = with maintainers; [ azd325 evanrichter ];
   };
 }
