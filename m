From: "Akshay" <nerdy@peppe.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htmlq: add nerdypepper as maintainer
Date: Wed, 08 Sep 2021 08:03:50 +0000
Message-ID: <137080.patch.6513c6e88e55@nixpkgs.nixlore.dev>
In-Reply-To: <137080@nixpkgs.nixlore.dev>
References: <137080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137080/commits/6513c6e88e5501e79aeb9a4dddee9652a6a4cafe
X-GitHub-Login: oppiliappan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/htmlq/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/htmlq/default.nix b/pkgs/development/tools/htmlq/default.nix
index 232b751c34b6..2dedd39e9419 100644
--- a/pkgs/development/tools/htmlq/default.nix
+++ b/pkgs/development/tools/htmlq/default.nix
@@ -21,6 +21,6 @@ rustPlatform.buildRustPackage rec {
     description = "Like jq, but for HTML";
     homepage = "https://github.com/mgdm/htmlq";
     license = licenses.mit;
-    maintainers = with maintainers; [ siraben ];
+    maintainers = with maintainers; [ siraben nerdypepper ];
   };
 }
