From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beep: add meta.mainProgam
Date: Tue, 29 Aug 2023 12:00:00 +0000
Message-ID: <252132.patch.a917cde4aa5f@nixpkgs.nixlore.dev>
In-Reply-To: <252132@nixpkgs.nixlore.dev>
References: <252132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252132/commits/a917cde4aa5f0948c11c3bdb23977cd5e5f8a2f9
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/beep/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/beep/default.nix b/pkgs/misc/beep/default.nix
index 31fbb82cc3573..180b53e1e7686 100644
--- a/pkgs/misc/beep/default.nix
+++ b/pkgs/misc/beep/default.nix
@@ -24,5 +24,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/spkr-beep/beep";
     license = licenses.gpl2Only;
     platforms = platforms.linux;
+    mainProgram = "beep";
   };
 }
