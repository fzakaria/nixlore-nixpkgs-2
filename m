From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/36] removed unneeded pam rule
Date: Sun, 24 May 2020 10:52:05 +0000
Message-ID: <88767.patch.dd8182839424@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/dd8182839424ecadb18d6f516439d535870a97c9
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/phosh-ui.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/programs/phosh-ui.nix b/nixos/modules/programs/phosh-ui.nix
index 9e4c458a81ec..f186d17747d0 100644
--- a/nixos/modules/programs/phosh-ui.nix
+++ b/nixos/modules/programs/phosh-ui.nix
@@ -47,7 +47,6 @@ in
         auth    required        pam_succeed_if.so user != root quiet_success
         auth    required        pam_securetty.so
         auth    requisite       pam_nologin.so
-        auth    optional        ${pkgs.gnome3.gnome_keyring}/lib/security/pam_gnome_keyring.so
       '';
     };
 
