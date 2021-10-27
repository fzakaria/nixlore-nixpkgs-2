From: "cherryblossom000" <31467609+cherryblossom000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jq: add homepage
Date: Wed, 27 Oct 2021 09:41:13 +0000
Message-ID: <143108.patch.179292cadf3d@nixpkgs.nixlore.dev>
In-Reply-To: <143108@nixpkgs.nixlore.dev>
References: <143108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143108/commits/179292cadf3d8ac222b248d1f87cc01ca5b8ae70
X-GitHub-Login: cherryblossom000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/jq/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
index 7206a6d7d24a..f18d09bf7d0e 100644
--- a/pkgs/development/tools/jq/default.nix
+++ b/pkgs/development/tools/jq/default.nix
@@ -67,6 +67,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "A lightweight and flexible command-line JSON processor";
+    homepage = "https://stedolan.github.io/jq/";
     license = licenses.mit;
     maintainers = with maintainers; [ raskin globin ];
     platforms = platforms.unix;
