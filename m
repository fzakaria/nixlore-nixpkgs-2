From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dorion: init
Date: Thu, 14 Sep 2023 20:10:32 +0000
Message-ID: <253572.c1720075747@nixpkgs.nixlore.dev>
In-Reply-To: <253572@nixpkgs.nixlore.dev>
References: <253572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253572#issuecomment-1720075747
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.2.0 is out, claiming to not pollute my home dir :grin: 

```diff
-  version = "1.1.0";
+  version = "1.2.0";

   src = fetchurl {
     url = "https://github.com/SpikeHD/Dorion/releases/download/v${finalAttrs.version}/Dorion_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-6PKH9OCfQrPc42CTDnwiB3tgd6KqfH/XjinrmfUaqBA=";
+    hash = "sha256-kpV/IUIzHgZYuFls+ThVnn/jGfZIwiCPJtB3mPHrf/U=";
   };
```
