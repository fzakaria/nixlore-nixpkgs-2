From: "Mateo Diaz" <mateodd@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] Update pkgs/tools/wayland/swww/default.nix
Date: Tue, 22 Nov 2022 02:26:45 +0000
Message-ID: <202280.patch.2a5bf1fcdfc8@nixpkgs.nixlore.dev>
In-Reply-To: <202280@nixpkgs.nixlore.dev>
References: <202280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202280/commits/2a5bf1fcdfc8658678bc9305677dfa0fda907367
X-GitHub-Login: mateodd25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Adam Stephens <2071575+adamcstephens@users.noreply.github.com>
---
 pkgs/tools/wayland/swww/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/wayland/swww/default.nix b/pkgs/tools/wayland/swww/default.nix
index 46c71e20fd5f..e33103aeb7f0 100644
--- a/pkgs/tools/wayland/swww/default.nix
+++ b/pkgs/tools/wayland/swww/default.nix
@@ -7,8 +7,8 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "Horus645";
     repo = pname;
-    rev = "v0.7.0";
-    sha256 = "ofJTL+9izMmwENaEVYQ7rjpoEFR1J2szkJxzYb09N7g=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ofJTL+9izMmwENaEVYQ7rjpoEFR1J2szkJxzYb09N7g=";
   };
   cargoSha256 = "sha256-ntulNQUQZ42CGvwnnQSMQsr/MDSNY/5/Aq2Ew9QItn8=";
   buildInputs = [ lz4 libxkbcommon ];
