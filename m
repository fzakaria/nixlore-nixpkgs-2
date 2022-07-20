From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinycc: fix for darwin
Date: Wed, 20 Jul 2022 13:03:20 +0000
Message-ID: <181990.rc925580699@nixpkgs.nixlore.dev>
In-Reply-To: <181990.rc925452585@nixpkgs.nixlore.dev>
References: <181990@nixpkgs.nixlore.dev> <181990.rc925452585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181990#discussion_r925580699
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14344,7 +14344,7 @@ with pkgs;
>      gconf = gnome2.GConf;
>    };
>  
> -  tinycc = callPackage ../development/compilers/tinycc { };
> +  tinycc = darwin.apple_sdk_11_0.callPackage ../development/compilers/tinycc { };

yep. ideally we can just get this merged to unblock deno & have a discussion elsewhere.

The new nixpkgs-architecture team might be interested https://github.com/nixpkgs-architecture
