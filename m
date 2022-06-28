From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foliate: add ebook reader module
Date: Tue, 28 Jun 2022 08:56:59 +0000
Message-ID: <179387.rc908222788@nixpkgs.nixlore.dev>
In-Reply-To: <179387.patch.327ee1a87a7f@nixpkgs.nixlore.dev>
References: <179387@nixpkgs.nixlore.dev> <179387.patch.327ee1a87a7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179387#discussion_r908222788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -297,6 +297,30 @@ rec {
>          merge = mergeEqualOption;
>      };
>  
> +    # Specialized subdomains of float
> +    floats =
> +      let

We don't need this let in.
