From: "Producer Matt" <58014742+ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove whitespace
Date: Sat, 15 Oct 2022 18:46:57 +0000
Message-ID: <196177.patch.bc791b77b975@nixpkgs.nixlore.dev>
In-Reply-To: <196177@nixpkgs.nixlore.dev>
References: <196177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196177/commits/bc791b77b9753cbf1ceb0225cd281e45a0d85e7f
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tere/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/tere/default.nix b/pkgs/tools/misc/tere/default.nix
index 7393e19bafaa..6145bc900323 100644
--- a/pkgs/tools/misc/tere/default.nix
+++ b/pkgs/tools/misc/tere/default.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   cargoSha256 = "sha256-hMAxKijmlckkCtQZiC5ubaZQKU2m99gL/MkYoU7zQxU=";
-  
+
   postPatch = ''
     rm .cargo/config.toml;
   '';
