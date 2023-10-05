From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snipe-it: 6.2.0 -> 6.2.1
Date: Thu, 05 Oct 2023 15:36:07 +0000
Message-ID: <259202.patch.8f7ae697403b@nixpkgs.nixlore.dev>
In-Reply-To: <259202@nixpkgs.nixlore.dev>
References: <259202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259202/commits/8f7ae697403b83590a7762dee71514cc6523bc0e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/snipe/snipe-it/releases/tag/v6.2.1
(cherry picked from commit 0a54393ce9edfadd7c8c2ee801cafc6d19e382ec)
---
 pkgs/servers/web-apps/snipe-it/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/snipe-it/default.nix b/pkgs/servers/web-apps/snipe-it/default.nix
index 22455312c6b2..f8b41acabd03 100644
--- a/pkgs/servers/web-apps/snipe-it/default.nix
+++ b/pkgs/servers/web-apps/snipe-it/default.nix
@@ -34,13 +34,13 @@ let
 
 in package.override rec {
   pname = "snipe-it";
-  version = "6.2.0";
+  version = "6.2.1";
 
   src = fetchFromGitHub {
     owner = "snipe";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0s8w98jd81cg3rr2h6i63qm72idxdbhgliz2bdka91cqq0zh6d88";
+    sha256 = "0kx5j9a2fbj9zy0i9r01z3lsbqlf488kn5b42fjs47nfzk1yznvx";
   };
 
   passthru.tests = nixosTests.snipe-it;
