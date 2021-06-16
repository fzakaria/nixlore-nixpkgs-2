From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:22:04 +0000
Message-ID: <126894.rc652849632@nixpkgs.nixlore.dev>
In-Reply-To: <126894.rc652633792@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.rc652633792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r652849632
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4725,10 +4725,6 @@ in
>  
>    flamerobin = callPackage ../applications/misc/flamerobin { };
>  
> -  flashtool = pkgsi686Linux.callPackage ../development/mobile/flashtool {
> -    inherit (androidenv.androidPkgs_9_0) platform-tools;
> -  };
> -

Fair enough. But the reason for this should be noted in the commit (and PR description) imho.
