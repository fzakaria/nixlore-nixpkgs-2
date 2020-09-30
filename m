From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: create options for smaller derivation
Date: Wed, 30 Sep 2020 15:55:04 +0000
Message-ID: <98998.rc497621429@nixpkgs.nixlore.dev>
In-Reply-To: <98998.patch.2e52fca7c81f@nixpkgs.nixlore.dev>
References: <98998@nixpkgs.nixlore.dev> <98998.patch.2e52fca7c81f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98998#discussion_r497621429
X-GitHub-Login: flokli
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

does systemd now depend on this somehow, or is this a leftover from the homed PR (and some of the dependencies that might have spilled over and caused this (possible) bootstrap problem)?
