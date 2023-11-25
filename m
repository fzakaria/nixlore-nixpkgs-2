From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libbass: 2.4.15 -> 2.4.17
Date: Sat, 25 Nov 2023 21:36:19 +0000
Message-ID: <256414.rc1405237993@nixpkgs.nixlore.dev>
In-Reply-To: <256414.rc1382381688@nixpkgs.nixlore.dev>
References: <256414@nixpkgs.nixlore.dev> <256414.rc1382381688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256414#discussion_r1405237993
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/libbass/default.nix b/pkgs/development/libraries/audio/libbass/default.nix
> @@ -2,20 +2,22 @@
> [...]
> +        i686_linux = "libs/x86/libbass.so";
> +        x86_64-linux = "libs/x86_64/libbass.so";
> +        armv7l-linux = "libs/armhf/libbass.so";
> +        aarch64-linux = "libs/aarch64/libbass.so";
>        };
>        urlpath = "bass24-linux.zip";
> -      sha256 = "1lmysxfhy727zskavml3ibg5w876ir88923bm17c21s59w5lh7l8";
> +      hash = "sha256-bud59LhdqCHUpTg88+gmZZKiuhCP9Zl2dU/A+Ka05P0=";

sorry for the long wait, had a few things to do

I also updated libbass_fx and added libbassmix, should I create a new pull request and bundle all of that there?

my commits being unverified and adding myself as a maintainer are postponed until I figure out how to selfhost an email server or finally decide to temporarily buy some service; is it alright if I set my email to a non-existent one and leave my commits unverified for now?
