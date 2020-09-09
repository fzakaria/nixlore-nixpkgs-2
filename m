From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/config: move nano to defaultPackages
Date: Wed, 09 Sep 2020 17:21:40 +0000
Message-ID: <97565.c689705629@nixpkgs.nixlore.dev>
In-Reply-To: <97565@nixpkgs.nixlore.dev>
References: <97565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97565#issuecomment-689705629
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed typos in the option description, should I just amend these to this pr or open a new one?
```diff
diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index e317a3a1ced..b366db2dfc9 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -74,7 +74,7 @@ in
         default = defaultPackages;
         example = literalExample "[]";
         description = ''
-          Set of packages users expect from a minimal linux istall.
+          Set of packages users expect from a minimal Linux install.
           Like systemPackages, they appear in
           /run/current-system/sw.  These packages are
           automatically available to all users, and are
```
