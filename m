From: "stuebinm" <stuebinm@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] nixos/nextcloud: fixed secretFile example
Date: Tue, 30 Mar 2021 18:28:01 +0000
Message-ID: <118093.patch.a8ecb909c077@nixpkgs.nixlore.dev>
In-Reply-To: <118093@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093/commits/a8ecb909c0774eac06c32a1fa18d7c1c0bc7d142
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 4c2030ad87b0..3173c7771236 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -393,7 +393,7 @@ in {
       description = ''
         Secret options which will be appended to nextcloud's config.php file (written as JSON, in the same
         form as the <xref linkend="opt-services.nextcloud.extraOptions"/> option), for example
-        '{"redis":{"password":"secret","timeout"=2}}'.
+        '{"redis":{"password":"secret"}}'.
       '';
     };
   };
