From: "Malte" <3236302+malte-christian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verifpal: enable tests
Date: Tue, 03 Aug 2021 15:20:01 +0000
Message-ID: <132560.patch.a5542798bca1@nixpkgs.nixlore.dev>
In-Reply-To: <132560@nixpkgs.nixlore.dev>
References: <132560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132560/commits/a5542798bca19894463619c868569ca2c73f3cea
X-GitHub-Login: malte-christian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/verifpal/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/security/verifpal/default.nix b/pkgs/tools/security/verifpal/default.nix
index d65d35122727..02f41477c7ef 100644
--- a/pkgs/tools/security/verifpal/default.nix
+++ b/pkgs/tools/security/verifpal/default.nix
@@ -16,8 +16,6 @@ buildGoModule rec {
 
   vendorSha256 = "XHeXonzRDHXayge5G3apvDarbOfTiV+UQ+IqSbrLkCk=";
 
-  doCheck = false;
-
   nativeBuildInputs = [ pigeon ];
 
   subPackages = [ "cmd/verifpal" ];
