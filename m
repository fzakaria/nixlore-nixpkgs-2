From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Sat, 23 Sep 2023 06:48:16 +0000
Message-ID: <250633.rc1334932901@nixpkgs.nixlore.dev>
In-Reply-To: <250633.rc1333500904@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.rc1333500904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1334932901
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -1,75 +1,33 @@
> [...]
>    ];
>  
> -  nativeBuildInputs = [
> +  nativeBuildInputs = base.nativeBuildInputs ++ [
>      boost.dev
> -    pkg-config
>      wrapGAppsHook
> +    python3

Yes, it's using Python during build-time.
