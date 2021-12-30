From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] obs-studio: 27.0.1 -> 27.2.0
Date: Thu, 30 Dec 2021 13:46:38 +0000
Message-ID: <152697.rc776732575@nixpkgs.nixlore.dev>
In-Reply-To: <152697.patch.2d7494e53ff3@nixpkgs.nixlore.dev>
References: <152697@nixpkgs.nixlore.dev> <152697.patch.2d7494e53ff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152697#discussion_r776732575
X-GitHub-Login: pasqui23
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

Once it runs, you should remove those lines and the file from nixpkgs, as the patch was incorporated upstream
