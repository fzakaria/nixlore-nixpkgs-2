From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Wed, 24 Aug 2022 10:38:06 +0000
Message-ID: <188086.rc953634542@nixpkgs.nixlore.dev>
In-Reply-To: <188086.patch.835b707d8324@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev> <188086.patch.835b707d8324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#discussion_r953634542
X-GitHub-Login: bjornfor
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

Has this patch been sent upstream?
