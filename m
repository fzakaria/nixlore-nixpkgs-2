From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-theme-switcher: init at 0.1
Date: Tue, 15 Feb 2022 23:27:53 +0000
Message-ID: <160183.rc807403953@nixpkgs.nixlore.dev>
In-Reply-To: <160183.patch.50e6588e384b@nixpkgs.nixlore.dev>
References: <160183@nixpkgs.nixlore.dev> <160183.patch.50e6588e384b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160183#discussion_r807403953
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34556,4 +34556,6 @@ with pkgs;
>    honeytail = callPackage ../servers/tracing/honeycomb/honeytail { };
>  
>    honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
> +
> +  plasma-theme-switcher = callPackage ../applications/misc/plasma-theme-switcher {};

we don't just add to the end of `all-packages.nix`

also, this could/should use `libsForQt5.callPackage`
