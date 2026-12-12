From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exhaustive: 0.17.1 -> 0.18.0
Date: Sat, 12 Dec 2026 19:49:52 +0000
Message-ID: <601502.patch.d8bb093434fd@nixpkgs.nixlore.dev>
In-Reply-To: <601502@nixpkgs.nixlore.dev>
References: <601502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601502/commits/d8bb093434fd071c4b16d81a258c0da101572e88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exhaustive/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/exhaustive/package.nix b/pkgs/by-name/ex/exhaustive/package.nix
index a1583b180031..c76ae1599265 100644
--- a/pkgs/by-name/ex/exhaustive/package.nix
+++ b/pkgs/by-name/ex/exhaustive/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "exhaustive";
-  version = "0.17.1";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "nishanths";
     repo = "exhaustive";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-fjvr4eCXnDrePqSZ30FzkR8fOatev2J54t6b936+O54=";
+    hash = "sha256-LI148NpQcPmjqIgV2/JTPB8ZVX7Lqb+wfaz7IQxDMz4=";
   };
 
-  vendorHash = "sha256-RSM6tV5mMwL69bsC/vlP8iq2AR71pkY6MjBcUnAYW8I=";
+  vendorHash = "sha256-ROrDSliu4iypRrDl+B+9b0tNDEYgQ2z7bmEL3O1P2Ro=";
 
   # Script tests expect the binary next to them, and -mod=vendor from GOFLAGS
   # breaks the testdata modules, which have no vendor directories.
