From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: 0.pre+date=2022-01-18 -> unstable-2022-08-22
Date: Thu, 25 Aug 2022 01:54:50 +0000
Message-ID: <188024.rc954432076@nixpkgs.nixlore.dev>
In-Reply-To: <188024.patch.87947c98363f@nixpkgs.nixlore.dev>
References: <188024@nixpkgs.nixlore.dev> <188024.patch.87947c98363f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188024#discussion_r954432076
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1431,7 +1431,7 @@ with pkgs;
>  
>    dosbox-staging = callPackage ../applications/emulators/dosbox-staging { };
>  
> -  duckstation = libsForQt5.callPackage ../applications/emulators/duckstation {};
> +  duckstation = qt6Packages.callPackage ../applications/emulators/duckstation {};

Remember me being more explicit next time.

I am trying to get rid of `rec` in my expressions, however many expressions that use `qt.*Packages` fail miserably.
