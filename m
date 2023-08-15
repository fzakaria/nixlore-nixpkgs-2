From: "caarlos0" <caarlos0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_21: bootstrap from 1.21
Date: Tue, 15 Aug 2023 13:32:58 +0000
Message-ID: <246935.rc1294602633@nixpkgs.nixlore.dev>
In-Reply-To: <246935.r1578569597@nixpkgs.nixlore.dev>
References: <246935@nixpkgs.nixlore.dev> <246935.r1578569597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246935#discussion_r1294602633
X-GitHub-Login: caarlos0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -52,6 +52,9 @@ assert (args' ? vendorHash && args' ? vendorSha256) -> throw "both `vendorHash`
>  let
>    args = removeAttrs args' [ "overrideModAttrs" "vendorSha256" "vendorHash" ];
>  
> +  GO111MODULE = "on";

I think this is default since go 1.18 or 1.17
