From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lklWithFirewall: re-add CONFIG_NFT_COUNTER option
Date: Sun, 05 Mar 2023 16:12:13 +0000
Message-ID: <219699.patch.aac84249fcf3@nixpkgs.nixlore.dev>
In-Reply-To: <219699@nixpkgs.nixlore.dev>
References: <219699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219699/commits/aac84249fcf3405af1077269e2a8a343c1ba0694
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/lkl/lkl-defconfig-enable-nftables             | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/virtualization/lkl/lkl-defconfig-enable-nftables b/pkgs/applications/virtualization/lkl/lkl-defconfig-enable-nftables
index d77cb4d20b74..4491aef6a012 100644
--- a/pkgs/applications/virtualization/lkl/lkl-defconfig-enable-nftables
+++ b/pkgs/applications/virtualization/lkl/lkl-defconfig-enable-nftables
@@ -198,6 +198,7 @@ CONFIG_NFT_BRIDGE_META=y
 CONFIG_NFT_BRIDGE_REJECT=y
 CONFIG_NFT_COMPAT=y
 CONFIG_NFT_CONNLIMIT=y
+CONFIG_NFT_COUNTER=y
 CONFIG_NFT_CT=y
 CONFIG_NFT_DUP_IPV4=y
 CONFIG_NFT_DUP_IPV6=y
