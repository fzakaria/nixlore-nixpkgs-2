From: "Antoine Viallon" <antoine@lesviallon.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] certbot-full: add certbot-dns-google and certbot-dns-ovh
Date: Fri, 15 Sep 2023 21:11:26 +0000
Message-ID: <255362.patch.a7e9282a10bf@nixpkgs.nixlore.dev>
In-Reply-To: <255362@nixpkgs.nixlore.dev>
References: <255362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255362/commits/a7e9282a10bf394f0573aadbde11482ceb787508
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fdb6e6ff0cf6..aeca42859403 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20983,6 +20983,8 @@ with pkgs;
 
   certbot-full = certbot.withPlugins (cp: with cp; [
     certbot-dns-cloudflare
+    certbot-dns-google
+    certbot-dns-ovh
     certbot-dns-rfc2136
     certbot-dns-route53
   ]);
