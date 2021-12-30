From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] obs-studio: 27.0.1 -> 27.2.0
Date: Thu, 30 Dec 2021 13:52:25 +0000
Message-ID: <152697.rc776734784@nixpkgs.nixlore.dev>
In-Reply-To: <152697.rc776732575@nixpkgs.nixlore.dev>
References: <152697@nixpkgs.nixlore.dev> <152697.rc776732575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152697#discussion_r776734784
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -59,7 +61,7 @@ mkDerivation rec {
>      ./Enable-file-access-and-universal-access-for-file-URL.patch
>  
>      # Lets obs-browser build against CEF 91.1.0+
> -    ./Change-product_version-to-user_agent_product.patch
> +    # ./Change-product_version-to-user_agent_product.patch

It does run. Forgot about removing this patch. Fixed. :)
