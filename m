From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Wed, 14 Dec 2022 17:46:38 +0000
Message-ID: <188002.rc1048779554@nixpkgs.nixlore.dev>
In-Reply-To: <188002.rc1047825538@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev> <188002.rc1047825538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#discussion_r1048779554
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -41,4 +41,14 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - A new `virtualisation.rosetta` module was added to allow running `x86_64` binaries through [Rosetta](https://developer.apple.com/documentation/apple-silicon/about-the-rosetta-translation-environment) inside virtualised NixOS guests on Apple silicon. This feature works by default with the [UTM](https://docs.getutm.app/) virtualisation [package](https://search.nixos.org/packages?channel=unstable&show=utm&from=0&size=1&sort=relevance&type=packages&query=utm).
>  
> +- A new parameter `recommendedBrotliSettings` has been added to `service.nginx`. Learn more about compression in Brotli format [here](https://github.com/google/ngx_brotli/blob/master/README.md)
> +  To activate parameter need to build nginx with brotli module. For example:

Fixed.
