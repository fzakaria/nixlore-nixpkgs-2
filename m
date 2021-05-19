From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools: update distributions
Date: Wed, 19 May 2021 02:36:11 +0000
Message-ID: <123612.rc634872917@nixpkgs.nixlore.dev>
In-Reply-To: <123612.rc634871404@nixpkgs.nixlore.dev>
References: <123612@nixpkgs.nixlore.dev> <123612.rc634871404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123612#discussion_r634872917
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -1168,7 +1195,7 @@ rec {
>      "passwd"
>    ];
>  
> -  commonDebianPackages = commonDebPackages ++ [ "sysvinit" "diff" "mktemp" ];
> +  commonDebianPackages = commonDebPackages ++ [ "sysvinit" "diff" ];

done
