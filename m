From: "liyangau" <li.yang@konghq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] deck: 1.25.0 -> 1.26.0
Date: Fri, 11 Aug 2023 13:35:45 +0000
Message-ID: <248533.patch.078cf44becff@nixpkgs.nixlore.dev>
In-Reply-To: <248533@nixpkgs.nixlore.dev>
References: <248533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248533/commits/078cf44becff8be6c6bcfb0eb86b3cc7a9bbb2d7
X-GitHub-Login: liyangau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/deck/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/deck/default.nix b/pkgs/applications/networking/deck/default.nix
index b0e662fccaa4..25e1f31f0d2e 100644
--- a/pkgs/applications/networking/deck/default.nix
+++ b/pkgs/applications/networking/deck/default.nix
@@ -21,7 +21,7 @@ in buildGoModule rec {
     "-X github.com/kong/deck/cmd.COMMIT=${short_hash}"
   ];
 
-  vendorSha256 = "sha256-jhLZvusYpX5fW1NCmJtwE/p9/wTwzA2hbwt657VsZts=";
+  vendorHash = "sha256-jhLZvusYpX5fW1NCmJtwE/p9/wTwzA2hbwt657VsZts=";
 
   passthru.updateScript = ./update.sh;
 
