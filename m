From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow: 2.4.1 -> 2.5.0
Date: Thu, 03 Jun 2021 10:28:18 +0000
Message-ID: <125328.rc644677575@nixpkgs.nixlore.dev>
In-Reply-To: <125328.rc643648558@nixpkgs.nixlore.dev>
References: <125328@nixpkgs.nixlore.dev> <125328.rc643648558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125328#discussion_r644677575
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -110,7 +110,7 @@ let
>        owner = "tensorflow";
>        repo = "tensorflow";
>        rev = "v${version}";
> -      sha256 = "sha256-J62QfP45g5nxN9Nqa1tAGyc4vD2JKh50ddHLrd6/qsY=";
> +      sha256 = "0v5qfzkfj9p7z50kp6zfq584n4pzyvjhsajbf5mpydgw4zm7af13";

yes, i also getting few errors currently. I had used hash using `nix-prefetch-url`

I will try to fix these.

If there is any option to mark this PR as WIP(Work in Progress)?
