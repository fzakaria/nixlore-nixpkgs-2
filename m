From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] exploitdb: set platforms
Date: Wed, 07 Jun 2023 17:22:01 +0000
Message-ID: <236484.patch.4ceeece56632@nixpkgs.nixlore.dev>
In-Reply-To: <236484@nixpkgs.nixlore.dev>
References: <236484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236484/commits/4ceeece566327b66750d5bc97104afa9050db9f4
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/exploitdb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/exploitdb/default.nix b/pkgs/tools/security/exploitdb/default.nix
index 2db133a72364..1d2ded625c2b 100644
--- a/pkgs/tools/security/exploitdb/default.nix
+++ b/pkgs/tools/security/exploitdb/default.nix
@@ -33,5 +33,6 @@ stdenv.mkDerivation rec {
     license = with licenses; [ gpl2Plus gpl3Plus mit ];
     maintainers = with maintainers; [ applePrincess fab ];
     mainProgram = "searchsploit";
+    platforms = platforms.unix;
   };
 }
