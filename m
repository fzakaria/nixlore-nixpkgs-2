From: "Aaron Honeycutt" <aaronhoneycutt@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add ProxySettings for Nginx Reverse Proxy
Date: Tue, 17 Jan 2023 15:12:12 +0000
Message-ID: <211247.patch.d4820f7c829f@nixpkgs.nixlore.dev>
In-Reply-To: <211247@nixpkgs.nixlore.dev>
References: <211247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211247/commits/d4820f7c829f425b24051c1424296cf8ba554a20
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pleroma.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/pleroma.md b/nixos/modules/services/networking/pleroma.md
index 7c499e1c616c..cb3ebe4e4667 100644
--- a/nixos/modules/services/networking/pleroma.md
+++ b/nixos/modules/services/networking/pleroma.md
@@ -134,6 +134,7 @@ services.nginx = {
   recommendedTlsSettings = true;
   recommendedOptimisation = true;
   recommendedGzipSettings = true;
+  recommendedProxySettings = true;
 
   recommendedProxySettings = false;
   # NOTE: if enabled, the NixOS proxy optimizations will override the Pleroma
