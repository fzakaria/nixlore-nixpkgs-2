From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] https://github.com/NixOS/nixpkgs/pull/208685#pullrequestreview-1245858860
Date: Thu, 12 Jan 2023 19:47:35 +0000
Message-ID: <210416.patch.3488cde70161@nixpkgs.nixlore.dev>
In-Reply-To: <210416@nixpkgs.nixlore.dev>
References: <210416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210416/commits/3488cde701612a610709edeba9fc11525cf892bd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/ath9k/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
index e3a1d6a13e81..a40ca4601762 100644
--- a/pkgs/os-specific/linux/firmware/ath9k/default.nix
+++ b/pkgs/os-specific/linux/firmware/ath9k/default.nix
@@ -116,7 +116,6 @@ stdenv.mkDerivation (finalAttrs: {
       ];
     */
 
-    sourceProvenance = [ lib.sourceTypes.fromSource ];
     homepage = "https://wireless.wiki.kernel.org/en/developers/gsoc/2012/ath9k_htc_open_firmware";
     downloadPage = "https://github.com/qca/open-ath9k-htc-firmware";
     changelog = "https://github.com/qca/open-ath9k-htc-firmware/tags";
