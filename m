From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sat, 13 Nov 2021 13:52:17 +0000
Message-ID: <131891.rc748725968@nixpkgs.nixlore.dev>
In-Reply-To: <131891.rc748068675@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.rc748068675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r748725968
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/makeicns/patch-IconFamily.m.diff b/pkgs/applications/graphics/makeicns/patch-IconFamily.m.diff
> @@ -0,0 +1,57 @@
> +--- makeicns/IconFamily.m	2012-01-19 22:16:19.000000000 +0100
> ++++ IconFamily.m	2013-10-29 15:51:30.000000000 +0100
> +@@ -85,7 +85,9 @@
> +
> + + (Handle) get32BitDataFromBitmapImageRep:(NSBitmapImageRep*)bitmapImageRep requiredPixelSize:(int)requiredPixelSize;
> +
> ++#if MAC_OS_X_VERSION_MIN_REQUIRED < 1090

10.12 currently.
