From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Fri, 13 Oct 2023 18:37:30 +0000
Message-ID: <260580.rc1358688436@nixpkgs.nixlore.dev>
In-Reply-To: <260580.rc1358353086@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.rc1358353086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1358688436
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25346,6 +25346,8 @@ with pkgs;
>  
>    trillian = callPackage ../tools/misc/trillian { };
>  
> +  tslib = callPackage ../by-name/ts/tslib/package.nix { };
> +

Thanks, I missed this when reading the outer level README.
