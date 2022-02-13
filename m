From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] taoup: 1.1.14 -> 1.1.15
Date: Sun, 13 Feb 2022 09:25:31 +0000
Message-ID: <159794.patch.f8a2e19f6e8a@nixpkgs.nixlore.dev>
In-Reply-To: <159794@nixpkgs.nixlore.dev>
References: <159794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159794/commits/f8a2e19f6e8ae005a8b647f09f7d3e336d927098
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/taoup/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/taoup/default.nix b/pkgs/tools/misc/taoup/default.nix
index 969df132be82..bd8de5e6e9ee 100644
--- a/pkgs/tools/misc/taoup/default.nix
+++ b/pkgs/tools/misc/taoup/default.nix
@@ -4,13 +4,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "taoup";
-  version = "1.1.14";
+  version = "1.1.15";
 
   src = fetchFromGitHub {
     owner = "globalcitizen";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1gs6f66fg1l504riw481nvyw7cchbr3qjks4mkj2qb3s9147ad8j";
+    sha256 = "sha256-FX/mEhkTdBmtISmrnreT/GDq4WUggGKP5oix9MB7Y8M=";
   };
 
   buildInputs = [ rubyEnv bash ncurses ];
