From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 12:31:57 +0000
Message-ID: <126894.rc652642086@nixpkgs.nixlore.dev>
In-Reply-To: <126894.rc652633792@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.rc652633792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r652642086
X-GitHub-Login: Stunkymonkey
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

@SuperSandro2000 suggested: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r651379506
