From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] charles4: 4.6.2 -> 4.6.4
Date: Mon, 04 Sep 2023 04:43:34 +0000
Message-ID: <253222.patch.669ca2d92d84@nixpkgs.nixlore.dev>
In-Reply-To: <253222@nixpkgs.nixlore.dev>
References: <253222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253222/commits/669ca2d92d8439d8c1d7f9554eaeb965f70c6fe8
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/charles/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
index f7749946f42ef..27fa0981f170e 100644
--- a/pkgs/applications/networking/charles/default.nix
+++ b/pkgs/applications/networking/charles/default.nix
@@ -57,7 +57,7 @@ let
       meta = with lib; {
         description = "Web Debugging Proxy";
         homepage = "https://www.charlesproxy.com/";
-        maintainers = with maintainers; [ kalbasit ];
+        maintainers = with maintainers; [ kalbasit kashw2 ];
         sourceProvenance = with sourceTypes; [ binaryBytecode ];
         license = licenses.unfree;
         platforms = platforms.unix;
@@ -66,8 +66,8 @@ let
 
 in {
   charles4 = (generic {
-    version = "4.6.2";
-    sha256 = "0r5rann7cq665ih0pa66k52081gylk85ashrwq1khbv2jf80yy52";
+    version = "4.6.4";
+    sha256 = "KEQYb90kt41dS3TJLZqdaV9P3mQA9UPsEyiFb/knm3w=";
     platform = "_amd64";
     jdk = jdk11;
   });
