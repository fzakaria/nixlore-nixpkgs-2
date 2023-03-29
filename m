From: "tuxa" <69870860+mrtuxa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update pkgs/development/libraries/concord/default.nix
Date: Wed, 29 Mar 2023 09:18:53 +0000
Message-ID: <223718.patch.78065cd389e8@nixpkgs.nixlore.dev>
In-Reply-To: <223718@nixpkgs.nixlore.dev>
References: <223718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223718/commits/78065cd389e8a362831860e4036e60e04161f264
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/development/libraries/concord/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/concord/default.nix b/pkgs/development/libraries/concord/default.nix
index 2e35f7fac400..c80a069a4761 100644
--- a/pkgs/development/libraries/concord/default.nix
+++ b/pkgs/development/libraries/concord/default.nix
@@ -21,4 +21,5 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     maintainers = with maintainers; [ mrtuxa ];
     platforms = platforms.linux;
-  };
\ No newline at end of file
+  };
+ 
\ No newline at end of file
