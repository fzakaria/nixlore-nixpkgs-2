From: "realweezerfan93" <aidendscheller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] bruh...
Date: Tue, 07 Mar 2023 20:35:11 +0000
Message-ID: <220039.patch.ae6551554421@nixpkgs.nixlore.dev>
In-Reply-To: <220039@nixpkgs.nixlore.dev>
References: <220039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220039/commits/ae6551554421baf2e021c847f23bd3b57e8ef038
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cf3b745e67ca2826341a53daca7f1d016728be0a)
---
 pkgs/tools/security/masscan/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/masscan/default.nix b/pkgs/tools/security/masscan/default.nix
index 3d80317d2abe..0afba8b55d63 100644
--- a/pkgs/tools/security/masscan/default.nix
+++ b/pkgs/tools/security/masscan/default.nix
@@ -57,4 +57,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = with maintainers; [ rnhmjoj ];
   };
-}
\ No newline at end of file
+}
