From: "Mateo Diaz" <mateodd@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] Add whitespaces for readability.
Date: Tue, 22 Nov 2022 02:26:48 +0000
Message-ID: <202280.patch.7c201f6b53bf@nixpkgs.nixlore.dev>
In-Reply-To: <202280@nixpkgs.nixlore.dev>
References: <202280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202280/commits/7c201f6b53bf4acc77184d110cd2cfd72d065bae
X-GitHub-Login: mateodd25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/swww/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/wayland/swww/default.nix b/pkgs/tools/wayland/swww/default.nix
index 91576ca2a7c0..70a61067a42e 100644
--- a/pkgs/tools/wayland/swww/default.nix
+++ b/pkgs/tools/wayland/swww/default.nix
@@ -10,10 +10,12 @@ rustPlatform.buildRustPackage rec {
     rev = "refs/tags/v${version}";
     hash = "sha256-ofJTL+9izMmwENaEVYQ7rjpoEFR1J2szkJxzYb09N7g=";
   };
+
   cargoSha256 = "sha256-ntulNQUQZ42CGvwnnQSMQsr/MDSNY/5/Aq2Ew9QItn8=";
   buildInputs = [ lz4 libxkbcommon ];
   doCheck = false; # Integration tests do not work in sandbox enviroment
   nativeBuildInputs = [ pkg-config ];
+
   meta = with lib; {
     description = "Efficient animated wallpaper daemon for wayland, controlled at runtime";
     homepage = "https://github.com/Horus645/swww";
