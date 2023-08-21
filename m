From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.readability-lxml: disable broken test on darwin
Date: Mon, 21 Aug 2023 01:17:55 +0000
Message-ID: <250407.rc1299489627@nixpkgs.nixlore.dev>
In-Reply-To: <250407.patch.262ff67b07ee@nixpkgs.nixlore.dev>
References: <250407@nixpkgs.nixlore.dev> <250407.patch.262ff67b07ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250407#discussion_r1299489627
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/readability-lxml/default.nix b/pkgs/development/python-modules/readability-lxml/default.nix
> @@ -31,8 +31,12 @@ buildPythonPackage rec {
>      timeout-decorator
>    ];
>  
> +  disabledTests = [
> +    # Test is broken on darwin

Could you please include the URL of the fixed PR in this comment?
