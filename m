From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] black: 21.7b0 -> 21.8b0
Date: Mon, 06 Sep 2021 07:01:35 +0000
Message-ID: <136792.rc702640594@nixpkgs.nixlore.dev>
In-Reply-To: <136792.rc702548774@nixpkgs.nixlore.dev>
References: <136792@nixpkgs.nixlore.dev> <136792.rc702548774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136792#discussion_r702640594
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -20,13 +21,13 @@
> [...]
> +  version = "21.8b0";
>  
>    disabled = pythonOlder "3.6";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "06d27adq6v6p8wspi0wwqz2pnq34p5jhnqvijbin54yyj5j3qdy8";
> +    sha256 = "sha256-VwYI0oqjrxeSuYxKM326xjZ4d7R7EriKtCCVz8GmJ8I=";

Ok. Thanks for the explanation and for introducing me to `nix-update` :smile:
