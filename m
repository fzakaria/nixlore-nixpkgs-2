From: "Carlos Alexandro Becker" <caarlos0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tasktimer: add caarlos0 to maintainers list
Date: Mon, 27 Mar 2023 13:46:25 +0000
Message-ID: <223395.patch.6cbbc1637988@nixpkgs.nixlore.dev>
In-Reply-To: <223395@nixpkgs.nixlore.dev>
References: <223395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223395/commits/6cbbc163798888916ec28e6a3ef75d58373739cb
X-GitHub-Login: caarlos0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Carlos Alexandro Becker <caarlos0@users.noreply.github.com>
---
 pkgs/applications/misc/tasktimer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/tasktimer/default.nix b/pkgs/applications/misc/tasktimer/default.nix
index ca5d6227375e..34ba140331d1 100644
--- a/pkgs/applications/misc/tasktimer/default.nix
+++ b/pkgs/applications/misc/tasktimer/default.nix
@@ -21,7 +21,7 @@ buildGoModule rec {
     description = "Task Timer (tt) is a dead simple TUI task timer";
     homepage = "https://github.com/caarlos0/tasktimer";
     license = licenses.mit;
-    maintainers = with maintainers; [ abbe ];
+    maintainers = with maintainers; [ abbe caarlos0 ];
     mainProgram = "tt";
   };
 }
