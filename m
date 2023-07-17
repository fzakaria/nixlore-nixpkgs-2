From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gocardless-pro: init at 1.45.0
Date: Mon, 17 Jul 2023 03:53:42 +0000
Message-ID: <243891.rc1264818164@nixpkgs.nixlore.dev>
In-Reply-To: <243891.patch.9b1bda6fffae@nixpkgs.nixlore.dev>
References: <243891@nixpkgs.nixlore.dev> <243891.patch.9b1bda6fffae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243891#discussion_r1264818164
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gocardless-pro/default.nix b/pkgs/development/python-modules/gocardless-pro/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    pytestCheckHook
> +    responses
> +    nose
> +  ];
> +
> +  meta = with lib; {
> +    description = "A client library for the GoCardless Pro API";
> +    homepage = "https://pypi.org/project/gocardless-pro/";

```suggestion
    homepage = "https://github.com/gocardless/gocardless-pro-python";
```
Wouldn't github be better for the homepage?
The source is also fetched from GitHub.
