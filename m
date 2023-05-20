From: "HollowMan6" <HollowMan6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-pdf: 0.1.5 -> 0.1.6
Date: Sat, 20 May 2023 08:00:59 +0000
Message-ID: <232225.rc1199576911@nixpkgs.nixlore.dev>
In-Reply-To: <232225.rc1199543442@nixpkgs.nixlore.dev>
References: <232225@nixpkgs.nixlore.dev> <232225.rc1199543442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232225#discussion_r1199576911
X-GitHub-Login: HollowMan6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-pdf/default.nix b/pkgs/tools/text/mdbook-pdf/default.nix
> @@ -28,6 +30,12 @@ rustPlatform.buildRustPackage rec {
>      CoreServices
>    ];
>  
> +  # Stop downloading from the Internet to
> +  # generate the Chrome Devtools Protocol
> +  preBuild = ''
> +    export DOCS_RS=true

Done! Thanks for reviewing!
