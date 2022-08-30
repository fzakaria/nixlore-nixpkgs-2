From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doppler: fix typo in description
Date: Tue, 30 Aug 2022 09:49:26 +0000
Message-ID: <188942.patch.976d6026f748@nixpkgs.nixlore.dev>
In-Reply-To: <188942@nixpkgs.nixlore.dev>
References: <188942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188942/commits/976d6026f748b59561dbe8812b3e5bb8af3828a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/doppler/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/doppler/default.nix b/pkgs/tools/security/doppler/default.nix
index ff762d020811..904af7e5660a 100644
--- a/pkgs/tools/security/doppler/default.nix
+++ b/pkgs/tools/security/doppler/default.nix
@@ -21,7 +21,7 @@ buildGoModule rec {
 
   meta = with lib; {
     homepage = "https://doppler.com";
-    description = "The official CLI for interacting with your Doppler Enclave secrets and configuation";
+    description = "The official CLI for interacting with your Doppler Enclave secrets and configuration";
     license = licenses.asl20;
     maintainers = with maintainers; [ lucperkins ];
   };
