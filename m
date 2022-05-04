From: "armeenm" <armeenm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hopper: 4.5.29 -> 5.5.3; libffi_3_3: init
Date: Wed, 04 May 2022 21:38:52 +0000
Message-ID: <169857.rc865406791@nixpkgs.nixlore.dev>
In-Reply-To: <169857.rc864089921@nixpkgs.nixlore.dev>
References: <169857@nixpkgs.nixlore.dev> <169857.rc864089921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169857#discussion_r865406791
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18482,6 +18482,7 @@ with pkgs;
>    libffcall = callPackage ../development/libraries/libffcall { };
>  
>    libffi = callPackage ../development/libraries/libffi { };
> +  libffi7 = callPackage ../development/libraries/libffi/7.nix { };

I'll go with libffi_3_3 to match most other things in nixpkgs (e.g. terraform_0_15).
