From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] Fix manual link to the PAM module
Date: Sun, 29 Nov 2020 05:06:03 +0000
Message-ID: <105319.patch.894208ad62d3@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/894208ad62d379172ee1786e6f591d6232371bf4
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 nixos/doc/manual/development/writing-modules.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/development/writing-modules.xml b/nixos/doc/manual/development/writing-modules.xml
index d244356dbed1..cf1689042e9e 100644
--- a/nixos/doc/manual/development/writing-modules.xml
+++ b/nixos/doc/manual/development/writing-modules.xml
@@ -24,7 +24,7 @@ xlink:href="https://github.com/NixOS/nixpkgs/tree/master/nixos/modules"><filenam
   options provided by other modules in its own implementation. For example, the
   module
   <link
-xlink:href="https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/pam.nix"><filename>pam.nix</filename></link>
+   xlink:href="https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/pam/default.nix"><filename>pam</filename></link>
   declares the option <option>security.pam.services</option> that allows other
   modules (e.g.
   <link
