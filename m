From: "Carlos Alexandro Becker" <caarlos0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timer: add caarlos0 to maintainers list
Date: Mon, 27 Mar 2023 13:49:00 +0000
Message-ID: <223397.patch.bc805499d9ae@nixpkgs.nixlore.dev>
In-Reply-To: <223397@nixpkgs.nixlore.dev>
References: <223397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223397/commits/bc805499d9aef332715154581f94ef24fa35f81c
X-GitHub-Login: caarlos0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm adding myself to the maintainers list of the software I maintain that is available here.

Signed-off-by: Carlos Alexandro Becker <caarlos0@users.noreply.github.com>
---
 pkgs/tools/misc/timer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/timer/default.nix b/pkgs/tools/misc/timer/default.nix
index abfd48b83a8d..6332f6de64ec 100644
--- a/pkgs/tools/misc/timer/default.nix
+++ b/pkgs/tools/misc/timer/default.nix
@@ -23,6 +23,6 @@ buildGoModule rec {
     description = "A `sleep` with progress";
     homepage = "https://github.com/caarlos0/timer";
     license = licenses.mit;
-    maintainers = with maintainers; [ zowoq ];
+    maintainers = with maintainers; [ zowoq caarlos0 ];
   };
 }
