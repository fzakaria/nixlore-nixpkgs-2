From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomcat*: add sourceProvenance binaryBytecode
Date: Sat, 20 May 2023 12:05:05 +0000
Message-ID: <233008.patch.ca7f83f6df6c@nixpkgs.nixlore.dev>
In-Reply-To: <233008@nixpkgs.nixlore.dev>
References: <233008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233008/commits/ca7f83f6df6c76f3354d6edc310a47d3c8434198
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/tomcat/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/http/tomcat/default.nix b/pkgs/servers/http/tomcat/default.nix
index eec573b72f66..d280c838c79d 100644
--- a/pkgs/servers/http/tomcat/default.nix
+++ b/pkgs/servers/http/tomcat/default.nix
@@ -26,6 +26,7 @@ let
       platforms = platforms.all;
       maintainers = [ ];
       license = [ licenses.asl20 ];
+      sourceProvenance = with sourceTypes; [ binaryBytecode ];
     };
   });
 
