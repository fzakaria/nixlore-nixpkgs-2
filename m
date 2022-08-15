From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicle-cli: correct license to `gpl3Plus`
Date: Mon, 15 Aug 2022 18:39:57 +0000
Message-ID: <186830.patch.cf87c044567f@nixpkgs.nixlore.dev>
In-Reply-To: <186830@nixpkgs.nixlore.dev>
References: <186830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186830/commits/cf87c044567f3a3a030a4dd6a3f31f5d6414b115
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/radicle-cli/default.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/radicle-cli/default.nix b/pkgs/applications/version-management/git-and-tools/radicle-cli/default.nix
index 0febc33a3cdd..a8df056774a2 100644
--- a/pkgs/applications/version-management/git-and-tools/radicle-cli/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/radicle-cli/default.nix
@@ -58,7 +58,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Command-line tooling for Radicle, a decentralized code collaboration network";
     homepage = "https://radicle.xyz";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ amesgen ];
     platforms = lib.platforms.unix;
     mainProgram = "rad";
