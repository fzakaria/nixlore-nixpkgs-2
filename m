From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nkeys: 0.4.18 -> 0.5.1
Date: Mon, 14 Dec 2026 02:46:16 +0000
Message-ID: <602161.patch.7df0ddc926b0@nixpkgs.nixlore.dev>
In-Reply-To: <602161@nixpkgs.nixlore.dev>
References: <602161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602161/commits/7df0ddc926b0cd4fa8dbf5ac1c8e3af68e1ddfe9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nk/nkeys/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nk/nkeys/package.nix b/pkgs/by-name/nk/nkeys/package.nix
index fc6da3ade9fb..8bb7ec2b334d 100644
--- a/pkgs/by-name/nk/nkeys/package.nix
+++ b/pkgs/by-name/nk/nkeys/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "nkeys";
-  version = "0.4.18";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "nats-io";
     repo = "nkeys";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eWK8AqvgfSYyOpQuZXtRt+oPZrL/eBKk8YE/AUnnglo=";
+    hash = "sha256-6CrhEZiy3k/5DN1zgpuCEumXUeVJoL3OQIQ2ahSuNFQ=";
   };
 
   vendorHash = "sha256-WszCsYEK0xOuSNI3UxJJLWKus8viVREaNj4xVQY6eBM=";
