From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Thu, 04 Jun 2020 10:34:40 +0000
Message-ID: <89453.rc435155920@nixpkgs.nixlore.dev>
In-Reply-To: <89453.rc435155530@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev> <89453.rc435155530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#discussion_r435155920
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -20,6 +20,8 @@
>  , vendorSha256 ? null
>  # Whether to delete the vendor folder supplied with the source.
>  , deleteVendor ? false
> +# Whether to use the vend tool to regenerate the vendor directory.
> +, useVend ? false

mhm. It might break our checksums again... For that reason we might want to test it.
