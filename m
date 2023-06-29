From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Thu, 29 Jun 2023 15:39:56 +0000
Message-ID: <240433.rc1246814417@nixpkgs.nixlore.dev>
In-Reply-To: <240433.r1505558421@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.r1505558421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1246814417
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/swift-corelibs/0004-Use-nixpkgs-icu.patch b/pkgs/os-specific/darwin/swift-corelibs/0004-Use-nixpkgs-icu.patch
> @@ -0,0 +1,157 @@
> [...]
> +                 Collections.subproj/CFArray.h
> +                 Collections.subproj/CFBag.h
> +@@ -243,6 +245,8 @@
> +                 Preferences.subproj/CFPreferences.c
> +                 Preferences.subproj/CFXMLPreferencesDomain.c
> +                 # RunLoop
> ++                RunLoop.subproj/CFMachPort.c
> ++                RunLoop.subproj/CFMessagePort.c

Can we add a comment to explain adding these two files? I see they exist in the current upstream source code but are commented out (for some reason).
