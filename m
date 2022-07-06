From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: 1.26.1 -> 1.26.2
Date: Wed, 06 Jul 2022 04:45:35 +0000
Message-ID: <180307.patch.e52e2d92734b@nixpkgs.nixlore.dev>
In-Reply-To: <180307@nixpkgs.nixlore.dev>
References: <180307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180307/commits/e52e2d92734b300463a56d4bdd109ff5b122b4f7
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tailscale/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
index dd2fc355dc6a..3a2ad6086ae9 100644
--- a/pkgs/servers/tailscale/default.nix
+++ b/pkgs/servers/tailscale/default.nix
@@ -2,15 +2,15 @@
 
 buildGoModule rec {
   pname = "tailscale";
-  version = "1.26.1";
+  version = "1.26.2";
 
   src = fetchFromGitHub {
     owner = "tailscale";
     repo = "tailscale";
     rev = "v${version}";
-    sha256 = "sha256-3WBvJI9uyzreUbk8ROYxXQgvttZ95OEepdzA4ZhdaJ0=";
+    sha256 = "sha256-PL3hiAuJQKX1oZWPnnxeuVnKwYUmjOaGYYgSmfHErCs=";
   };
-  vendorSha256 = "sha256-NHmMkYfGgAEFjvFvKaPoaAuzeDbTJAw+85fZcxVA2jY=";
+  vendorSha256 = "sha256-UdZllmOkNa4kKVgBe0GLPiTrXPlNTnQ2ZhvpVi6MBCw=";
 
   nativeBuildInputs = lib.optionals stdenv.isLinux [ makeWrapper ];
 
