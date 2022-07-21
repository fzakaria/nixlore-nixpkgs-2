From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: add platforms
Date: Thu, 21 Jul 2022 02:12:11 +0000
Message-ID: <182294.patch.643bc7dd2315@nixpkgs.nixlore.dev>
In-Reply-To: <182294@nixpkgs.nixlore.dev>
References: <182294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182294/commits/643bc7dd2315a038cd609f55a63f9eb220c7e7db
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
