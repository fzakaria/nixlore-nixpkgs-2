From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cachix: 1.3.1 -> 1.3.3
Date: Fri, 17 Mar 2023 17:12:22 +0000
Message-ID: <221688.rc1140498400@nixpkgs.nixlore.dev>
In-Reply-To: <221688.patch.d99eb5e079fb@nixpkgs.nixlore.dev>
References: <221688@nixpkgs.nixlore.dev> <221688.patch.d99eb5e079fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221688#discussion_r1140498400
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -194,6 +194,19 @@ in {
>      hls-stylish-haskell-plugin = null;
>    };
>  
> +  http-api-data = super.http-api-data_0_5;
> +  attoparsec-iso8601 = super.attoparsec-iso8601_1_1_0_0;
> +
> +  swagger2 = dontCheck super.swagger2;

What's the story here? Can you add a comment/link an upstream issue if applicable?
