From: "Slava" <53832230+janTasija@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update firefox.nix
Date: Wed, 15 Feb 2023 12:02:38 +0000
Message-ID: <216471.patch.5d75de4867a3@nixpkgs.nixlore.dev>
In-Reply-To: <216471@nixpkgs.nixlore.dev>
References: <216471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216471/commits/5d75de4867a31f8cf4bca56cf0d6ee1068890c1c
X-GitHub-Login: slavalamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/programs/firefox: fixed link to Mozilla's documentation
---
 nixos/modules/programs/firefox.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
index dfd912cdf5c1..9857a1a0eb57 100644
--- a/nixos/modules/programs/firefox.nix
+++ b/nixos/modules/programs/firefox.nix
@@ -42,7 +42,7 @@ in
       description = mdDoc ''
         Group policies to install.
 
-        See [Mozilla's documentation](https://github.com/mozilla/policy-templates/blob/master/README.md")
+        See [Mozilla's documentation](https://github.com/mozilla/policy-templates/blob/master/README.md)
         for a list of available options.
 
         This can be used to install extensions declaratively! Check out the
