From: =?utf-8?q?Lo=C3=AFc_Reynier?= <88983487+loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] license-generator: fix `metadata.description`
Date: Tue, 15 Mar 2022 13:15:43 +0000
Message-ID: <164265.patch.3f17d46820e7@nixpkgs.nixlore.dev>
In-Reply-To: <164265@nixpkgs.nixlore.dev>
References: <164265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164265/commits/3f17d46820e76498f362374650bb57b5c2b28b62
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/tools/misc/license-generator/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/license-generator/default.nix b/pkgs/tools/misc/license-generator/default.nix
index 737b37d8df0b..b880c66f971c 100644
--- a/pkgs/tools/misc/license-generator/default.nix
+++ b/pkgs/tools/misc/license-generator/default.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage rec {
     cargoSha256 = "sha256-Yh9q/aYHXUF2eIFpJ7ccgeyIO5mQMgRDCNr+ZyS166Y=";
 
     meta = with lib; {
-      description = "A command-line tool for generating license files.";
+      description = "Command-line tool for generating license files";
       homepage = "https://github.com/azu/license-generator";
       license = licenses.mit;
       maintainers = with maintainers; [ loicreynier ];
