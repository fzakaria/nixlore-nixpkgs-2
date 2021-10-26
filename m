From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: 2.13.3 -> 3.0.1
Date: Tue, 26 Oct 2021 15:16:35 +0000
Message-ID: <142630.c952044269@nixpkgs.nixlore.dev>
In-Reply-To: <142630@nixpkgs.nixlore.dev>
References: <142630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142630#issuecomment-952044269
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was related to the bump but 3.0.2 is scheduled to be released on two days and an RC is available that fixes the previous error

```
    git-lfs: 3.0.1 → 3.0.2-rc

diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
index 0eb806bfeea..019aed3bbd7 100644
--- a/pkgs/applications/version-management/git-lfs/default.nix
+++ b/pkgs/applications/version-management/git-lfs/default.nix
@@ -2,13 +2,13 @@
 
 buildGoPackage rec {
   pname = "git-lfs";
-  version = "3.0.1";
+  version = "3.0.2-rc";
 
   src = fetchFromGitHub {
-    rev = "v${version}";
+    rev = "06cf73e220ced839313a4cc3b2a2cb617b206658";
     owner = "git-lfs";
     repo = "git-lfs";
-    sha256 = "0989wai2k1gzkmwk5x6f6llsf0nn5jr5dpwayw4f8bws09da6dm6";
+    sha256 = "sha256-w4Ht5hvTdErW6gQ0Qygv6NHo1C2ON6wK7LGX1OD6V0w=";
   };
```

https://github.com/git-lfs/git-lfs/pull/4706
