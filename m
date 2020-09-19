From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add nodePackages vega-cli and vega-lite
Date: Sat, 19 Sep 2020 12:34:22 +0000
Message-ID: <97908.rc491416704@nixpkgs.nixlore.dev>
In-Reply-To: <97908.patch.9c12892e7ba1@nixpkgs.nixlore.dev>
References: <97908@nixpkgs.nixlore.dev> <97908.patch.9c12892e7ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97908#discussion_r491416704
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -181,6 +181,20 @@ let
>        ];
>      };
>  
> +    vega-lite = super.vega-lite.override {
> +        postInstall = ''
> +	# npx tries to install vega from scratch at vegalite runtime if it
> +	# can't find it. We thus replace it with a direct call to the nix
> +	# derivation.

```suggestion
        # npx tries to install vega from scratch at vegalite runtime if it
        # can't find it. We thus replace it with a direct call to the nix
        # derivation.
        postInstall = ''
```
