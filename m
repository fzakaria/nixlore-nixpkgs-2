From: "evils" <30512529+evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/re/readexe/package.nix
Date: Mon, 07 Aug 2023 19:08:09 +0000
Message-ID: <247799.patch.1e68e18065db@nixpkgs.nixlore.dev>
In-Reply-To: <247799@nixpkgs.nixlore.dev>
References: <247799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247799/commits/1e68e18065dbc787318b18bf36e3d95e24e68a64
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Donovan Glover <donovan@dglover.co>
---
 pkgs/by-name/re/readexe/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/readexe/package.nix b/pkgs/by-name/re/readexe/package.nix
index eeee7a7e27bb..6a0173652806 100644
--- a/pkgs/by-name/re/readexe/package.nix
+++ b/pkgs/by-name/re/readexe/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "segin";
     repo = "readexe";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-CT1EZQ3t7+5onmcUz5yGxDI24dyelUwYZFcL8YWZgPw=";
   };
 
