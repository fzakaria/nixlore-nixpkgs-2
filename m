From: "Heinz Deinhart" <w_github@nix.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ddnet: 16.0 -> 16.0.1
Date: Wed, 30 Mar 2022 08:01:14 +0000
Message-ID: <166379.patch.6fabd819a05d@nixpkgs.nixlore.dev>
In-Reply-To: <166379@nixpkgs.nixlore.dev>
References: <166379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166379/commits/6fabd819a05d748d657421ebdda301e2763d5f3b
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ddnet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
index 72ff8c3306b1..2aa88ab59315 100644
--- a/pkgs/games/ddnet/default.nix
+++ b/pkgs/games/ddnet/default.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ddnet";
-  version = "16.0";
+  version = "16.0.1";
 
   src = fetchFromGitHub {
     owner = "ddnet";
     repo = pname;
     rev = version;
-    sha256 = "sha256-9X8po0qNGNzRNHZ+aDsqyomTa5WZlw74bw/ibwLfMNk=";
+    sha256 = "sha256-QbMiq4vb5yDUG0p7oYcxy4+u47okHIjVTJl/b5MimBQ=";
   };
 
   nativeBuildInputs = [ cmake ninja pkg-config ];
