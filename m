From: "philipp" <philipp@xndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmate-ssh-server: mark as insecure
Date: Tue, 07 Dec 2021 14:18:17 +0000
Message-ID: <149370.patch.c40627e6d420@nixpkgs.nixlore.dev>
In-Reply-To: <149370@nixpkgs.nixlore.dev>
References: <149370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149370/commits/c40627e6d420ad647dec4b2dc90f1c0f780df755
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 91bc99e964843ecfb03ff9636bef8ca6deaba279)
---
 pkgs/servers/tmate-ssh-server/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/tmate-ssh-server/default.nix b/pkgs/servers/tmate-ssh-server/default.nix
index ea564e6791da..472bf1f12b9a 100644
--- a/pkgs/servers/tmate-ssh-server/default.nix
+++ b/pkgs/servers/tmate-ssh-server/default.nix
@@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
     license     = licenses.mit;
     platforms   = platforms.unix;
     maintainers = with maintainers; [ ];
+    knownVulnerabilities = [ "CVE-2021-44513" "CVE-2021-44512" ];
   };
 }
 
