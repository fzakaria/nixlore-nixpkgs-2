From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentracker: mark linux only
Date: Sun, 16 Jan 2022 14:29:13 +0000
Message-ID: <155223.patch.438b4fd0e32c@nixpkgs.nixlore.dev>
In-Reply-To: <155223@nixpkgs.nixlore.dev>
References: <155223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155223/commits/438b4fd0e32c3fe746505ad80b5612468e2121d8
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/opentracker/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/games/opentracker/default.nix b/pkgs/tools/games/opentracker/default.nix
index e68f9a958b4c..6386d5daaf0e 100644
--- a/pkgs/tools/games/opentracker/default.nix
+++ b/pkgs/tools/games/opentracker/default.nix
@@ -60,5 +60,6 @@ buildDotnetModule rec {
     license = licenses.mit;
     maintainers = [ maintainers.ivar ];
     mainProgram = "OpenTracker";
+    platforms = platforms.linux;
   };
 }
