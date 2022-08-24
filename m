From: "the-argus" <the-argus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Wed, 24 Aug 2022 23:21:30 +0000
Message-ID: <188086.rc954374210@nixpkgs.nixlore.dev>
In-Reply-To: <188086.rc953634542@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev> <188086.rc953634542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#discussion_r954374210
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -160,6 +160,10 @@ let
>        ./patches/no-build-timestamps.patch
>        # For bundling Widevine (DRM), might be replaceable via bundle_widevine_cdm=true in gnFlags:
>        ./patches/widevine-79.patch
> +      # for declarative extension installation
> +      # (search for extensions at CHROMIUM_EXTENSION_DIRECTORY instead of 
> +      # /usr/share/chromium/extensions)
> +      ./patches/extension-search-path.patch

No, I checked the source code of both chromium and ungoogled chromium, neither has this patch as far as I can tell.
