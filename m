From: "Tom McLaughlin" <pyro777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/tools/geckodriver/default.nix
Date: Fri, 07 Oct 2022 00:19:02 +0000
Message-ID: <194839.patch.b72525e1932b@nixpkgs.nixlore.dev>
In-Reply-To: <194839@nixpkgs.nixlore.dev>
References: <194839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194839/commits/b72525e1932bc902f6de4da3daa7962d9363ff86
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Weinelt <mweinelt@users.noreply.github.com>
---
 pkgs/development/tools/geckodriver/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/geckodriver/default.nix b/pkgs/development/tools/geckodriver/default.nix
index ba290ce88644..203178eed8d8 100644
--- a/pkgs/development/tools/geckodriver/default.nix
+++ b/pkgs/development/tools/geckodriver/default.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "geckodriver";
-    rev = "9b5f85c4b61b8add460f56eff9b26071fb7f6c4f";
+    rev = "refs/tags/v${version}";
     sha256 = "sha256-sUu1D3HAxUTQFas4ylQ9LYC0dcKPyljoU+keENg17os=";
   };
 
