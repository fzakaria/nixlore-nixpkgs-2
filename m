From: "Joe Edmonds" <joe-github-com@elem.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ssmtp: minor typo fix
Date: Thu, 22 Oct 2020 16:34:49 +0000
Message-ID: <101397.patch.1d420c8115ea@nixpkgs.nixlore.dev>
In-Reply-To: <101397@nixpkgs.nixlore.dev>
References: <101397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101397/commits/1d420c8115ead38afd2c4ab235af3d009919a364
X-GitHub-Login: joee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ssmtp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/ssmtp.nix b/nixos/modules/programs/ssmtp.nix
index 15d2750c193f..98ff21bd37f2 100644
--- a/nixos/modules/programs/ssmtp.nix
+++ b/nixos/modules/programs/ssmtp.nix
@@ -1,6 +1,6 @@
 # Configuration for `ssmtp', a trivial mail transfer agent that can
 # replace sendmail/postfix on simple systems.  It delivers email
-# directly to an SMTP server defined in its configuration file, wihout
+# directly to an SMTP server defined in its configuration file, without
 # queueing mail locally.
 
 { config, lib, pkgs, ... }:
