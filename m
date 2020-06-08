From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Mon, 08 Jun 2020 03:03:36 +0000
Message-ID: <89775.rc436437288@nixpkgs.nixlore.dev>
In-Reply-To: <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev> <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#discussion_r436437288
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
> @@ -1,8 +1,8 @@
>  {requireFile, autoPatchelfHook, pkgs, pkgs_i686, licenseAccepted ? false}:
>  
> -{ toolsVersion ? "25.2.5"
> -, platformToolsVersion ? "29.0.6"
> -, buildToolsVersions ? [ "28.0.3" ]
> +{ toolsVersion ? "26.1.1"
> +, platformToolsVersion ? "30.0.2"

Another incredibly lame problem: Google removes old platform-tools versions from their XML. I've found that I need to manually add them to the generated packages.
