From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Tue, 19 Sep 2023 08:07:43 +0000
Message-ID: <249464.rc1329735950@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1313441784@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1313441784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1329735950
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -11,13 +13,16 @@
> [...]
>  
>  , pname ? "kicad"
>  , stable ? true
>  , withNgspice ? !stdenv.isDarwin
>  , libngspice
>  , withScripting ? true
>  , python3
> +, thirdPartyPackages ? [ ]

We've added documentation near the top of this file. Please reopen if you have any further suggestions!
