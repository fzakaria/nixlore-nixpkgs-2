From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/83] kerbrute: drop doCheck to re-enable installCheckPhase
Date: Sun, 13 Dec 2026 17:30:41 +0000
Message-ID: <601939.patch.7c42c3a70e99@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/7c42c3a70e99e8975fb626718ac01284e974d88b
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I64766694e4b346d5f4236c1c4203d99c6a6a6964
---
 pkgs/by-name/ke/kerbrute/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ke/kerbrute/package.nix b/pkgs/by-name/ke/kerbrute/package.nix
index 9eaecfbbf20e..e84240b5f947 100644
--- a/pkgs/by-name/ke/kerbrute/package.nix
+++ b/pkgs/by-name/ke/kerbrute/package.nix
@@ -14,9 +14,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-ok/yttRSkCaEdV4aM2670qERjgDBll6Oi3L5TV5YEEA=";
   };
 
-  # This package does not have any tests
-  doCheck = false;
-
   propagatedBuildInputs = with python3.pkgs; [
     impacket
   ];
