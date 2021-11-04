From: "gsebil08" <gauthier.sebille@decathlon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rdkafka: 1.8.0 -> 1.8.2 Solves ssl.ca.location bug introduced in 1.8.0: https://github.com/edenhill/librdkafka/releases/tag/v1.8.2
Date: Thu, 04 Nov 2021 16:03:15 +0000
Message-ID: <144626.patch.5c1b0266f4cc@nixpkgs.nixlore.dev>
In-Reply-To: <144626@nixpkgs.nixlore.dev>
References: <144626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144626/commits/5c1b0266f4cc42e9b017f7e1d0aff0ca0a2f7e80
X-GitHub-Login: Gau-thier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/rdkafka/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/rdkafka/default.nix b/pkgs/development/libraries/rdkafka/default.nix
index 051dae8eab47..829b298107f9 100644
--- a/pkgs/development/libraries/rdkafka/default.nix
+++ b/pkgs/development/libraries/rdkafka/default.nix
@@ -30,4 +30,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ commandodev ];
   };
-}
\ No newline at end of file
+}
