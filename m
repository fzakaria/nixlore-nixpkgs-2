From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/dae: use port type instead int
Date: Mon, 11 Sep 2023 16:37:42 +0000
Message-ID: <254582.patch.1ff17519063e@nixpkgs.nixlore.dev>
In-Reply-To: <254582@nixpkgs.nixlore.dev>
References: <254582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254582/commits/1ff17519063edb36403242137aef497a52f7a8af
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dae.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dae.nix b/nixos/modules/services/networking/dae.nix
index a80466c34098..3c7f386d2d48 100644
--- a/nixos/modules/services/networking/dae.nix
+++ b/nixos/modules/services/networking/dae.nix
@@ -48,7 +48,7 @@ in
           options = {
             enable = mkEnableOption "enable";
             port = mkOption {
-              type = types.int;
+              type = types.port;
               description = ''
                 Port to be opened. Consist with field `tproxy_port` in config file.
               '';
