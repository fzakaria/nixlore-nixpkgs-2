From: "tbaggaley" <tbaggaley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: update repo.json
Date: Wed, 22 Dec 2021 16:08:00 +0000
Message-ID: <150380.rc774002809@nixpkgs.nixlore.dev>
In-Reply-To: <150380.patch.0ad7ad0f0d06@nixpkgs.nixlore.dev>
References: <150380@nixpkgs.nixlore.dev> <150380.patch.0ad7ad0f0d06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150380#discussion_r774002809
X-GitHub-Login: tbaggaley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
> @@ -4,7 +4,7 @@
>  
>  { toolsVersion ? "26.1.1"
>  , platformToolsVersion ? "31.0.3"
> -, buildToolsVersions ? [ "31.0.0" ]
> +, buildToolsVersions ? [ "32.0.0" ]
>  , includeEmulator ? false
>  , emulatorVersion ? "30.6.3"

Would be good to get this merged for API level 32 support (and newer emulators).

Just a heads up to update emuator version here too to keep in sync with repo.json - would subsume https://github.com/NixOS/nixpkgs/pull/150122 

```suggestion
, emulatorVersion ? "31.2.2"
```
