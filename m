From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] podman-compose: hash nitpicking
Date: Tue, 18 May 2021 22:16:01 +0000
Message-ID: <123591.patch.8bb4cc751eb3@nixpkgs.nixlore.dev>
In-Reply-To: <123591@nixpkgs.nixlore.dev>
References: <123591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123591/commits/8bb4cc751eb38e95d2dec46043b0e313d2276143
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@gmail.com>
---
 pkgs/applications/virtualization/podman-compose/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/podman-compose/default.nix b/pkgs/applications/virtualization/podman-compose/default.nix
index 587ea92ea202..2a6d2a20c44e 100644
--- a/pkgs/applications/virtualization/podman-compose/default.nix
+++ b/pkgs/applications/virtualization/podman-compose/default.nix
@@ -13,7 +13,7 @@ buildPythonApplication rec {
     repo = "podman-compose";
     owner = "containers";
     rev = "62d2024feecf312e9591cc145f49cee9c70ab4fe";
-    sha256 = "sha256:17992imkvi6129wvajsp0iz5iicfmh53i20qy2mzz17kcz30r2pp";
+    sha256 = "17992imkvi6129wvajsp0iz5iicfmh53i20qy2mzz17kcz30r2pp";
   };
 
   propagatedBuildInputs = [ pyyaml ];
