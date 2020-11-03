From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Tue, 03 Nov 2020 21:38:07 +0000
Message-ID: <98299.rc516970196@nixpkgs.nixlore.dev>
In-Reply-To: <98299.rc495794372@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev> <98299.rc495794372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r516970196
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12944,7 +12944,7 @@ in
>  
>    herqq = libsForQt514.callPackage ../development/libraries/herqq { };
>  
> -  hidapi = callPackage ../development/libraries/hidapi { };
> +  hidapi = callPackage ../development/libraries/hidapi { systemd = systemdMinimal; };

My suggestion is now done for both those packages.
