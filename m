From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sq: 0.56.0 -> 0.56.1
Date: Sun, 13 Dec 2026 04:29:44 +0000
Message-ID: <601669.patch.4078bb5a4781@nixpkgs.nixlore.dev>
In-Reply-To: <601669@nixpkgs.nixlore.dev>
References: <601669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601669/commits/4078bb5a478156a55afb19f9987288f61cc29329
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/sq/package.nix b/pkgs/by-name/sq/sq/package.nix
index 4924bbd66ba2..7587d5f4682d 100644
--- a/pkgs/by-name/sq/sq/package.nix
+++ b/pkgs/by-name/sq/sq/package.nix
@@ -12,13 +12,13 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "sq";
-  version = "0.56.0";
+  version = "0.56.1";
 
   src = fetchFromGitHub {
     owner = "neilotoole";
     repo = "sq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/iRw6fQw0EVM+XPlZQGTT744UT1N9SGk5swDnySMW0c=";
+    hash = "sha256-STLjDO9UyxfAOyCf3aFLbpxjedpNFyFnl5TmU+tSeHA=";
   };
 
   vendorHash = "sha256-LUS8EJvoP/q8ckuOfc+7XNzxqesatG0EnrUXri71jyI=";
