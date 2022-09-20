From: "Jan Christoph Ebersbach" <jceb@e-jc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chore(dyff): add additional maintainer
Date: Tue, 20 Sep 2022 07:55:15 +0000
Message-ID: <192036.patch.aa76485ac794@nixpkgs.nixlore.dev>
In-Reply-To: <192036@nixpkgs.nixlore.dev>
References: <192036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192036/commits/aa76485ac7944f858470a66f051f6e078c94fb16
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/dyff/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/dyff/default.nix b/pkgs/development/tools/dyff/default.nix
index c124749b6fd0..ab69117eb519 100644
--- a/pkgs/development/tools/dyff/default.nix
+++ b/pkgs/development/tools/dyff/default.nix
@@ -52,6 +52,6 @@ buildGoModule rec {
     '';
     homepage = "https://github.com/homeport/dyff";
     license = licenses.mit;
-    maintainers = with maintainers; [ edlimerkaj ];
+    maintainers = with maintainers; [ edlimerkaj, jceb ];
   };
 }
