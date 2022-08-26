From: "Felipe Silva" <felipeqq2@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soulseekqt: add main program
Date: Fri, 26 Aug 2022 17:42:27 +0000
Message-ID: <188409.patch.1d3dc3d7213c@nixpkgs.nixlore.dev>
In-Reply-To: <188409@nixpkgs.nixlore.dev>
References: <188409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188409/commits/1d3dc3d7213c51366eefc52876ae4e2e8fac076d
X-GitHub-Login: felipeqq2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should allow running soulseek with `nix run`.
---
 pkgs/applications/networking/p2p/soulseekqt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/p2p/soulseekqt/default.nix b/pkgs/applications/networking/p2p/soulseekqt/default.nix
index c281756bed35..3faf7ce6a76b 100644
--- a/pkgs/applications/networking/p2p/soulseekqt/default.nix
+++ b/pkgs/applications/networking/p2p/soulseekqt/default.nix
@@ -52,6 +52,7 @@ mkDerivation rec {
   meta = with lib; {
     description = "Official Qt SoulSeek client";
     homepage = "https://www.slsknet.org";
+    mainProgram = "SoulseekQt";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
     maintainers = [ ];
