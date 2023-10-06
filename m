From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uhd: build with utils by default
Date: Fri, 06 Oct 2023 09:36:26 +0000
Message-ID: <258968.rc1348483795@nixpkgs.nixlore.dev>
In-Reply-To: <258968.patch.2c9957e42f2e@nixpkgs.nixlore.dev>
References: <258968@nixpkgs.nixlore.dev> <258968.patch.2c9957e42f2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258968#discussion_r1348483795
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/uhd/default.nix b/pkgs/applications/radio/uhd/default.nix
> @@ -13,7 +13,7 @@
>  , python3
>  , buildPackages
>  , enableExamples ? false
> -, enableUtils ? false
> +, enableUtils ? true
>  , libusb1
>  , enableDpdk ? false

Could we enable this feature by default while at it? Same for `enablePythonApi` - if we include Python references, let's go all the way.
