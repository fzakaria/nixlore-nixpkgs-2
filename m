From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: Implement cmdline-tools and patcher
Date: Mon, 02 Jan 2023 23:34:36 +0000
Message-ID: <208793.rc1060211470@nixpkgs.nixlore.dev>
In-Reply-To: <208793.rc1060189400@nixpkgs.nixlore.dev>
References: <208793@nixpkgs.nixlore.dev> <208793.rc1060189400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208793#discussion_r1060211470
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
> @@ -2,7 +2,7 @@
>  , licenseAccepted ? false
>  }:
>  
> -{ toolsVersion ? "26.1.1"
> +{ cmdLineToolsVersion ? "8.0"
>  , platformToolsVersion ? "33.0.3"
>  , buildToolsVersions ? [ "33.0.1" ]
>  , includeEmulator ? false

>it's obsolete, and if you check the repo.json there's only one version of it available. However, if you download the cmdline-tools independently, then extract it, then try to download any packages with sdkmanager, then it always downloads and extracts the tools! That's why I didn't give any choice to people! Apparently it should always be there,even that it's obsolete. If you like I can check it again.

Maybe I'm misunderstanding too? It always requires the tools?
