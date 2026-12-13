From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] september: 0.6.1 -> 0.7.1
Date: Sun, 13 Dec 2026 21:23:27 +0000
Message-ID: <602048.patch.52979d6f789f@nixpkgs.nixlore.dev>
In-Reply-To: <602048@nixpkgs.nixlore.dev>
References: <602048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602048/commits/52979d6f789f71db46497241e17f30f34c8c6050
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213212327.wB5Qqxk3gwlNwmfIG7A8RsS9Tg4xhphOW7HA7H_hkqU@z>

---
 pkgs/by-name/se/september/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/september/package.nix b/pkgs/by-name/se/september/package.nix
index 3fdfc0c2b9e6..7e4eab3f4f85 100644
--- a/pkgs/by-name/se/september/package.nix
+++ b/pkgs/by-name/se/september/package.nix
@@ -9,17 +9,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "september";
-  version = "0.6.1";
+  version = "0.7.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "gemrest";
     repo = "september";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oPkcZqGgCQJXva+yRFB7W+vmTkU+AS8xaxIqaV9aKrM=";
+    hash = "sha256-vIv9FRjGilzxWo11ZwxQoXKdrQNvVHXWDDC/1SWzYSk=";
   };
 
-  cargoHash = "sha256-yNdQxaV/7W2dm04ERWp3f7SEU5TSn5FLvibMD27OUqc=";
+  cargoHash = "sha256-KFh85rBO72ENRas5oAqAnZHT8o2JUsR0aG6CP5C19uA=";
 
   nativeBuildInputs = [
     pkg-config
