From: "Stefan Schroeder" <ondekoza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Rename sha256 to hash in default.nix
Date: Sun, 28 May 2023 18:00:16 +0000
Message-ID: <234656.patch.708fda3089a7@nixpkgs.nixlore.dev>
In-Reply-To: <234656@nixpkgs.nixlore.dev>
References: <234656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234656/commits/708fda3089a7612b3be3b41fcc491ca13c68a99a
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ttfsample/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ttfsample/default.nix b/pkgs/tools/misc/ttfsample/default.nix
index 614b0ddfcfdb..d84b93e20c27 100644
--- a/pkgs/tools/misc/ttfsample/default.nix
+++ b/pkgs/tools/misc/ttfsample/default.nix
@@ -8,7 +8,7 @@ buildGoModule rec {
 		owner = "StefanSchroeder";
 		repo = "ttfsample";
 		rev = "${version}";
-		sha256 = "sha256-qB6n0xaBvjmBOOId4SLjc5Oi59DbtvLdSUw98AZcn0o=";
+		hash = "sha256-qB6n0xaBvjmBOOId4SLjc5Oi59DbtvLdSUw98AZcn0o=";
 
 	};
 	vendorSha256 = "sha256-7kse3MYIj3Q0WL/fgR6TFmMGNQUSKuJM7+IqB83rwFY=";
