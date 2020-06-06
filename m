From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stig: update to 0.11.0a
Date: Sat, 06 Jun 2020 06:07:58 +0000
Message-ID: <89557.c639990628@nixpkgs.nixlore.dev>
In-Reply-To: <89557@nixpkgs.nixlore.dev>
References: <89557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89557#issuecomment-639990628
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git i/pkgs/applications/networking/p2p/stig/default.nix w/pkgs/applications/networking/p2p/stig/default.nix
index 764d88c4d1a..98fd41e8bcd 100644
--- i/pkgs/applications/networking/p2p/stig/default.nix
+++ w/pkgs/applications/networking/p2p/stig/default.nix
@@ -34,7 +34,6 @@ python3Packages.buildPythonApplication rec {
     pyxdg
     blinker
     natsort
-    maxminddb
     setproctitle
   ];
 
```

Geoip support was removed.
