From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFirefox: add manage-storage support
Date: Wed, 30 Mar 2022 07:04:36 +0000
Message-ID: <166141.rc838187386@nixpkgs.nixlore.dev>
In-Reply-To: <166141.rc837707340@nixpkgs.nixlore.dev>
References: <166141@nixpkgs.nixlore.dev> <166141.rc837707340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166141#discussion_r838187386
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -282,6 +283,11 @@ let
>  
>          install -D -t $out/share/applications $desktopItem/share/applications/*
>  
> +        mkdir -p $out/lib/mozilla/managed-storage

Thanks, updated!
