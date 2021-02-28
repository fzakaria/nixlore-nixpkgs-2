From: "Benedikt Tissot" <benedikt.tissot@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] git-credential-gopass: remove redundant platforms
Date: Sun, 28 Feb 2021 17:28:31 +0000
Message-ID: <114682.patch.540c6fb9c4bb@nixpkgs.nixlore.dev>
In-Reply-To: <114682@nixpkgs.nixlore.dev>
References: <114682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114682/commits/540c6fb9c4bb8307bade7c119f48f3c0670e0988
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gopass/git-credential.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/security/gopass/git-credential.nix b/pkgs/tools/security/gopass/git-credential.nix
index e4c1d8c9ac72..fb0da2c1a093 100644
--- a/pkgs/tools/security/gopass/git-credential.nix
+++ b/pkgs/tools/security/gopass/git-credential.nix
@@ -37,6 +37,5 @@ buildGoModule rec {
     homepage = "https://github.com/gopasspw/git-credential-gopass";
     license = licenses.mit;
     maintainers = with maintainers; [ benneti ];
-    platforms = platforms.unix;
   };
 }
