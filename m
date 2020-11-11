From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo-geth: init at 2020.09.04
Date: Wed, 11 Nov 2020 18:00:21 +0000
Message-ID: <98726.rc521541248@nixpkgs.nixlore.dev>
In-Reply-To: <98726.rc503439193@nixpkgs.nixlore.dev>
References: <98726@nixpkgs.nixlore.dev> <98726.rc503439193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98726#discussion_r521541248
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/turbo-geth.nix b/pkgs/applications/blockchains/turbo-geth.nix
> @@ -0,0 +1,52 @@
> [...]
> +  overrideModAttrs = (_: {
> +    postBuild = ''
> +      cp -r --reflink=auto ${usb}/libusb vendor/github.com/karalabe/usb
> +      cp -r --reflink=auto ${usb}/hidapi vendor/github.com/karalabe/usb
> +      cp -r --reflink=auto ${evmc}/include vendor/github.com/ethereum/evmc/v7
> +      cp -r --reflink=auto ${evmc}/lib vendor/github.com/ethereum/evmc/v7
> +    '';
> +  });

So much nicer! :pray: :sparkles:
