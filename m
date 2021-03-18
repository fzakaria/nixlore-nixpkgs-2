From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] qutebrowser: add pynacl for qute-keepassxc
Date: Thu, 18 Mar 2021 09:22:32 +0000
Message-ID: <116724.patch.3a711876fcd0@nixpkgs.nixlore.dev>
In-Reply-To: <116724@nixpkgs.nixlore.dev>
References: <116724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116724/commits/3a711876fcd0eaef47eb3c8f2d06e0cdda7bbd04
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requested by @wedens.
---
 pkgs/applications/networking/browsers/qutebrowser/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index 593b1ec2718f..6fa585e7ded4 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -60,6 +60,7 @@ in mkDerivationWith python3Packages.buildPythonApplication rec {
     # scripts and userscripts libs
     tldextract beautifulsoup4
     pyreadability pykeepass stem
+    pynacl
     # extensive ad blocking
     adblock
   ]
