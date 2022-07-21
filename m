From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: add platforms
Date: Thu, 21 Jul 2022 02:49:13 +0000
Message-ID: <182297.patch.a8a9eb8b499e@nixpkgs.nixlore.dev>
In-Reply-To: <182297@nixpkgs.nixlore.dev>
References: <182297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182297/commits/a8a9eb8b499ee7673f647082f448e1a849d1c84d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 643bc7dd2315a038cd609f55a63f9eb220c7e7db)
---
 pkgs/development/libraries/ffmpeg/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 682b1aecf1e4..855586649b74 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -239,6 +239,7 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.gpl3;
     maintainers = with maintainers; [ ];
+    platforms = platforms.all;
     inherit branch knownVulnerabilities;
   };
 }
