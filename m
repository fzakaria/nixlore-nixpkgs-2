From: "Emile" <mail@emile.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixed the indentation (tabs->spaces)
Date: Fri, 23 Jul 2021 08:59:40 +0000
Message-ID: <131201.patch.4e2fe073ef51@nixpkgs.nixlore.dev>
In-Reply-To: <131201@nixpkgs.nixlore.dev>
References: <131201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131201/commits/4e2fe073ef518275701db59eb08df2908265c8ea
X-GitHub-Login: HanEmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/interactsh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/interactsh/default.nix b/pkgs/tools/misc/interactsh/default.nix
index efb7f461290d..c91178a75c6a 100644
--- a/pkgs/tools/misc/interactsh/default.nix
+++ b/pkgs/tools/misc/interactsh/default.nix
@@ -28,7 +28,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "An Out of bounds interaction gathering server and client library";
     longDescription = ''
-		Interactsh is an Open-Source Solution for Out of band Data Extraction, A tool designed to detect bugs that cause external interactions, For example - Blind SQLi, Blind CMDi, SSRF, etc.
+      Interactsh is an Open-Source Solution for Out of band Data Extraction, A tool designed to detect bugs that cause external interactions, For example - Blind SQLi, Blind CMDi, SSRF, etc.
     '';
     homepage = "https://github.com/projectdiscovery/interactsh";
     license = licenses.mit;
