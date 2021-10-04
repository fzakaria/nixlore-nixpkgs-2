From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] vscode-extensions: 2021-10-02
Date: Mon, 04 Oct 2021 00:52:24 +0000
Message-ID: <140326.rc720974498@nixpkgs.nixlore.dev>
In-Reply-To: <140326.rc720757628@nixpkgs.nixlore.dev>
References: <140326@nixpkgs.nixlore.dev> <140326.rc720757628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140326#discussion_r720974498
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
> @@ -41,13 +41,13 @@ in vscode-utils.buildVscodeMarketplaceExtension rec {
> [...]
>    };
>  
>    vsix = fetchurl {
>      name = "${mktplcRef.publisher}-${mktplcRef.name}.zip";
>      url = "https://github.com/microsoft/vscode-python/releases/download/${mktplcRef.version}/ms-python-release.vsix";
> -    sha256 = "0y2HN4WGYUUXBfqp8Xb4oaA0hbLZmE3kDUXMBAOjvPQ=";
> +    sha256 = "sha256-AkwvslTEuqMDBcjReUtcAi1bnobH0SajmWwlcoCQu4A=";
>    };

Sounds like a recipe to fix #137314.
