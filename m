From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] minimap2: no support for aarch64
Date: Sun, 02 Jan 2022 10:38:23 +0000
Message-ID: <153189.patch.4fd962da451c@nixpkgs.nixlore.dev>
In-Reply-To: <153189@nixpkgs.nixlore.dev>
References: <153189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153189/commits/4fd962da451c442f26aa16a7b00e5640ae4034b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/minimap2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/biology/minimap2/default.nix b/pkgs/applications/science/biology/minimap2/default.nix
index 51b58e671fa4..d7c0bb96ed86 100644
--- a/pkgs/applications/science/biology/minimap2/default.nix
+++ b/pkgs/applications/science/biology/minimap2/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
     homepage = "https://lh3.github.io/minimap2";
     license = licenses.mit;
     platforms = platforms.all;
+    badPlatforms = [ platforms.aarch64 ];
     maintainers = [ maintainers.arcadio ];
   };
 }
