From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaysettings: init at 0.3.0
Date: Sat, 18 Jun 2022 06:36:54 +0000
Message-ID: <175197.rc900706027@nixpkgs.nixlore.dev>
In-Reply-To: <175197.rc889590550@nixpkgs.nixlore.dev>
References: <175197@nixpkgs.nixlore.dev> <175197.rc889590550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175197#discussion_r900706027
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35435,4 +35435,6 @@ with pkgs;
>    honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
>  
>    mictray = callPackage ../tools/audio/mictray { };
> +
> +  swaysettings = callPackage  ../tools/system/swaysettings { };

Ok moved
