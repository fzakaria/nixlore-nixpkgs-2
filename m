From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Removing myself from oed maintainer list
Date: Tue, 22 Jun 2021 01:45:05 +0000
Message-ID: <127739.patch.54fdc7235dcb@nixpkgs.nixlore.dev>
In-Reply-To: <127739@nixpkgs.nixlore.dev>
References: <127739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127739/commits/54fdc7235dcbbfe4c9cfe3cda88a828d60256033
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/oed/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/oed/default.nix b/pkgs/applications/editors/oed/default.nix
index 1039bfc4aa74..2281ca8c08b3 100644
--- a/pkgs/applications/editors/oed/default.nix
+++ b/pkgs/applications/editors/oed/default.nix
@@ -18,7 +18,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/ibara/oed";
     description = "Portable ed editor from OpenBSD";
     license = with licenses; [ bsd2 ];
-    maintainers = with maintainers; [ AndersonTorres ];
     platforms = platforms.unix;
   };
 }
