From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netdata-go-d-plugin: 0.50.0 -> 0.51.2 + expose
Date: Sat, 04 Mar 2023 22:39:51 +0000
Message-ID: <218980.rc1125568720@nixpkgs.nixlore.dev>
In-Reply-To: <218980.rc1125510141@nixpkgs.nixlore.dev>
References: <218980@nixpkgs.nixlore.dev> <218980.rc1125510141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218980#discussion_r1125568720
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9280,6 +9280,8 @@ with pkgs;
>    netdata = callPackage ../tools/system/netdata {
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation IOKit;
>    };
> +  # Exposed here so the bots can auto-upgrade it
> +  netdata-go-d-plugin = callPackage ../tools/system/netdata/go.d.plugin.nix {};

:+1: thanks, done!
