From: "frlan" <frlan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homebank: 5.5.6 -> 5.6.3
Date: Thu, 29 Jun 2023 07:55:41 +0000
Message-ID: <239582.rc1246261375@nixpkgs.nixlore.dev>
In-Reply-To: <239582.rc1242590544@nixpkgs.nixlore.dev>
References: <239582@nixpkgs.nixlore.dev> <239582.rc1242590544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239582#discussion_r1246261375
X-GitHub-Login: frlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/homebank/default.nix b/pkgs/applications/office/homebank/default.nix
> @@ -3,12 +3,11 @@
> [...]
> +  version = "5.6.3";
>    src = fetchurl {
> -    url = "http://homebank.free.fr/public/homebank-${version}.tar.gz";
> -    sha256 = "sha256-Rg6OjHLkwVIDnXqzqPXA8DxqSdrh2T6V/gLBND8vx9o=";
> +    url = "http://homebank.free.fr/public/sources/homebank-${version}.tar.gz";
> +    sha256 = "419475f564bbd9be7f4101b1197ce53ea21e8374bcf0505391406317ed823828";
>    };
> -

Any link to docu how to generated it? Wasn't able to find it
