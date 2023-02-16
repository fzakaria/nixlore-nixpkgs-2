From: "bl0v3" <bl0v3@bl0v3.mailme.at.bl0v3_followed_by_dot_and_com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] fixed doc
Date: Thu, 16 Feb 2023 23:03:58 +0000
Message-ID: <216713.patch.9abeee7aab52@nixpkgs.nixlore.dev>
In-Reply-To: <216713@nixpkgs.nixlore.dev>
References: <216713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216713/commits/9abeee7aab52788f4c06c3558835ed5f7bfaed47
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/rutorrent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
index e32aec081a2e..e6ee43113a03 100644
--- a/nixos/modules/services/web-apps/rutorrent.nix
+++ b/nixos/modules/services/web-apps/rutorrent.nix
@@ -64,7 +64,7 @@ in {
       plugins = mkOption {
         type = with types; listOf (either str package);
         default = [ "httprpc" ];
-        example = literalExample ''[ "httprpc" "data" "diskspace" "edit" "erasedata" "theme" "trafic" ]'';
+        example = literalExpression ''[ "httprpc" "data" "diskspace" "edit" "erasedata" "theme" "trafic" ]'';
         description = ''
           List of plugins to enable. See the list of <link xlink:href="https://github.com/Novik/ruTorrent/wiki/Plugins#currently-there-are-the-following-plugins">available plugins</link>. Note: the <literal>unpack</literal> plugin needs the nonfree <literal>unrar</literal> package.
           You need to either enable one of the <literal>rpc</literal> or <literal>httprpc</literal> plugin or enable the <xref linkend="opt-services.rutorrent.nginx.exposeInsecureRPC2mount"/> option.
