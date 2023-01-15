From: "Christian Bourjau" <christian.bourjau@quantco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] howard-hinnant-date: Build on unix
Date: Sun, 15 Jan 2023 16:30:43 +0000
Message-ID: <210946.patch.fd3efff8dcbf@nixpkgs.nixlore.dev>
In-Reply-To: <210946@nixpkgs.nixlore.dev>
References: <210946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210946/commits/fd3efff8dcbfb218e5c017d329fdabb2dccbce42
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The howard-hinnant-date library supports unix not only linux.
---
 pkgs/development/libraries/howard-hinnant-date/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/howard-hinnant-date/default.nix b/pkgs/development/libraries/howard-hinnant-date/default.nix
index 6c35126143ec..b69c903adf08 100644
--- a/pkgs/development/libraries/howard-hinnant-date/default.nix
+++ b/pkgs/development/libraries/howard-hinnant-date/default.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     description = "A date and time library based on the C++11/14/17 <chrono> header";
     homepage = "https://github.com/HowardHinnant/date";
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ r-burns ];
   };
 }
