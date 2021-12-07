From: "philipp" <philipp@xndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmate-ssh-server: mark as insecure
Date: Tue, 07 Dec 2021 10:02:24 +0000
Message-ID: <149318.patch.91bc99e96484@nixpkgs.nixlore.dev>
In-Reply-To: <149318@nixpkgs.nixlore.dev>
References: <149318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149318/commits/91bc99e964843ecfb03ff9636bef8ca6deaba279
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
