From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-opnsense-exporter: 0.0.20 -> 0.0.23
Date: Sun, 13 Dec 2026 02:57:08 +0000
Message-ID: <601650.patch.569f89363907@nixpkgs.nixlore.dev>
In-Reply-To: <601650@nixpkgs.nixlore.dev>
References: <601650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601650/commits/569f89363907582a4b7f1e46c42d8b644de2c650
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-opnsense-exporter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-opnsense-exporter/package.nix b/pkgs/by-name/pr/prometheus-opnsense-exporter/package.nix
index 4bc9e9139554..06e806aded4a 100644
--- a/pkgs/by-name/pr/prometheus-opnsense-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-opnsense-exporter/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "prometheus-opnsense-exporter";
-  version = "0.0.20";
+  version = "0.0.23";
 
   src = fetchFromGitHub {
     owner = "AthennaMind";
     repo = "opnsense-exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3gvczi8hqXqFtWFuyOqzqeDE+U+3vT0E52d1oGrLDM8=";
+    hash = "sha256-BsLkBiZ1TBPyhLR4bAaX5aC2hnTUgsPpnAkvMqRPWGE=";
   };
 
   ldflags = [
