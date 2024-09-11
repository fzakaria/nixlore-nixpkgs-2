From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sasquatch: 4.4 -> 4.5.1-1
Date: Wed, 11 Sep 2024 19:23:22 +0000
Message-ID: <219169.rc1755442213@nixpkgs.nixlore.dev>
In-Reply-To: <219169.rc1755275951@nixpkgs.nixlore.dev>
References: <219169@nixpkgs.nixlore.dev> <219169.rc1755275951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219169#discussion_r1755442213
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12301,7 +12301,7 @@ with pkgs;
>  
>    sanctity = callPackage ../tools/misc/sanctity { };
>  
> -  sasquatch = callPackage ../tools/filesystems/sasquatch { };
> +  sasquatch-v4be = callPackage ../by-name/sa/sasquatch/package.nix { bigEndian = true; };

Is this how you'd like it?
https://github.com/NixOS/nixpkgs/pull/219169/files#diff-276d44079aa310eda1d4e6bc92d2ffedcf4c0cf9fb5c5f988502809efc60089fR3
