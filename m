From: "Sivizius" <sivizius@sivizius.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/duosec: Fixed hyperlink in description
Date: Sun, 17 Jul 2022 19:36:53 +0000
Message-ID: <181879.patch.bd20f0cb9051@nixpkgs.nixlore.dev>
In-Reply-To: <181879@nixpkgs.nixlore.dev>
References: <181879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181879/commits/bd20f0cb905106432b353635a938964b1d0f61dd
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed hyperlink in description of option security.duosec.groups: link-text.
---
 nixos/modules/security/duosec.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/duosec.nix b/nixos/modules/security/duosec.nix
index bbe246fe229e..80c333311614 100644
--- a/nixos/modules/security/duosec.nix
+++ b/nixos/modules/security/duosec.nix
@@ -72,7 +72,7 @@ in
           If specified, Duo authentication is required only for users
           whose primary group or supplementary group list matches one
           of the space-separated pattern lists. Refer to
-          <link xlink:href="https://duo.com/docs/duounix"/> for details.
+          <link xlink:href="https://duo.com/docs/duounix">for details</link>.
         '';
       };
 
