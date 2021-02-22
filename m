From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] all-packages.nix: remove trailing whitespace
Date: Mon, 22 Feb 2021 01:08:31 +0000
Message-ID: <113967.patch.264fa7a0c307@nixpkgs.nixlore.dev>
In-Reply-To: <113967@nixpkgs.nixlore.dev>
References: <113967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113967/commits/264fa7a0c30785f07aafa93bb546e1f9f40df686
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e60a9fa18f9a..5551c7c7c227 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -897,7 +897,7 @@ in
   ammonite = if scala == scala_2_12 then ammonite_2_12 else ammonite_2_13;
   inherit (callPackages ../development/tools/ammonite/3.nix {})
     ammonite_3_00;
-    
+
   amp = callPackage ../applications/editors/amp {};
 
   ams = callPackage ../applications/audio/ams {};
