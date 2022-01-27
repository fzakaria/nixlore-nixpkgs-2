From: "Philipp" <philipp+dev@xndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: Add swaylock
Date: Thu, 27 Jan 2022 18:32:25 +0000
Message-ID: <157032.patch.b9f60c02e45f@nixpkgs.nixlore.dev>
In-Reply-To: <157032@nixpkgs.nixlore.dev>
References: <157032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157032/commits/b9f60c02e45fe1c5ba4f76dcffdb410db1f4b036
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 21202c55fe28..c44104bcad88 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -1057,6 +1057,7 @@ in
         # Most of these should be moved to specific modules.
         i3lock = {};
         i3lock-color = {};
+        swaylock = {};
         vlock = {};
         xlock = {};
         xscreensaver = {};
