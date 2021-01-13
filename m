From: "ilian" <ilian@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rpcs3: update maintainers
Date: Wed, 13 Jan 2021 16:35:47 +0000
Message-ID: <109293.patch.e05cbb82e171@nixpkgs.nixlore.dev>
In-Reply-To: <109293@nixpkgs.nixlore.dev>
References: <109293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109293/commits/e05cbb82e171f24cd412925eda77081ead33e730
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/rpcs3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/rpcs3/default.nix b/pkgs/misc/emulators/rpcs3/default.nix
index 4b0d698905f4..4ed6852c17e8 100644
--- a/pkgs/misc/emulators/rpcs3/default.nix
+++ b/pkgs/misc/emulators/rpcs3/default.nix
@@ -47,7 +47,7 @@ mkDerivation {
   meta = with lib; {
     description = "PS3 emulator/debugger";
     homepage = "https://rpcs3.net/";
-    maintainers = with maintainers; [ abbradar neonfuz nocent ];
+    maintainers = with maintainers; [ abbradar neonfuz ilian ];
     license = licenses.gpl2;
     platforms = [ "x86_64-linux" ];
   };
