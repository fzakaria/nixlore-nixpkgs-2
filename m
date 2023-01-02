From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: Implement cmdline-tools and patcher
Date: Mon, 02 Jan 2023 23:19:13 +0000
Message-ID: <208793.rc1060209190@nixpkgs.nixlore.dev>
In-Reply-To: <208793.rc1060189400@nixpkgs.nixlore.dev>
References: <208793@nixpkgs.nixlore.dev> <208793.rc1060189400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208793#discussion_r1060209190
X-GitHub-Login: hadilq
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

Used a boolean instead of a nullable. check [952737f](https://github.com/NixOS/nixpkgs/pull/208793/commits/952737ff484a22eed6069771a05ffc3ae44a9236). Makes sense?
