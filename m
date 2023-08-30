From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfdyndns: v0.0.4 -> v0.0.5
Date: Wed, 30 Aug 2023 22:09:31 +0000
Message-ID: <252450.patch.b844b939fdff@nixpkgs.nixlore.dev>
In-Reply-To: <252450@nixpkgs.nixlore.dev>
References: <252450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252450/commits/b844b939fdffffa763d7db46b1b0c7e233e59d05
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/dyndns/cfdyndns/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/dyndns/cfdyndns/default.nix b/pkgs/applications/networking/dyndns/cfdyndns/default.nix
index af52ed7b64bab..70cf802a6df5d 100644
--- a/pkgs/applications/networking/dyndns/cfdyndns/default.nix
+++ b/pkgs/applications/networking/dyndns/cfdyndns/default.nix
@@ -2,15 +2,15 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cfdyndns";
-  version = "0.0.4";
+  version = "0.0.5";
   src = fetchFromGitHub {
     owner = "colemickens";
     repo = "cfdyndns";
     rev = "v${version}";
-    hash = "sha256-kgpTKhMvxuy+Q9M5U/PKJt7pZ2kSQxkCNjNu8aIyutg=";
+    hash = "sha256-oaoUnl5cdOtgVXRYZURoeYSCSWyN/emTg6jcu7BIIGg=";
   };
 
-  cargoHash = "sha256-78TQkRHEbSaCyCM48hH1h8GG0BGJmC2zc7gTZc2t9Nc=";
+  cargoHash = "sha256-4vCvWTL9GV9tcoq5YfziPUBBgdt4cPA2/ekOlP8EkNA=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
