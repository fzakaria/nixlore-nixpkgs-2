From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] quarto: added 'x86_64-darwin' 'aarch64-linux' 'aarch64-darwin' to platforms
Date: Fri, 06 Oct 2023 19:58:00 +0000
Message-ID: <259443.patch.edd2e49f9904@nixpkgs.nixlore.dev>
In-Reply-To: <259443@nixpkgs.nixlore.dev>
References: <259443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259443/commits/edd2e49f9904e5c377d76bf74351e1d12e5b9016
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/quarto/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
index e87243fe8ef0..cb6a0cbe04d5 100644
--- a/pkgs/development/libraries/quarto/default.nix
+++ b/pkgs/development/libraries/quarto/default.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation (final: {
     changelog = "https://github.com/quarto-dev/quarto-cli/releases/tag/v${version}";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ minijackson mrtarantoga ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin"];
     sourceProvenance = with sourceTypes; [ binaryNativeCode binaryBytecode ];
   };
 })
