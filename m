From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 29 May 2023 20:01:37 +0000
Message-ID: <234651.rc1209535200@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1209288102@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1209288102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1209535200
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -312,4 +319,68 @@ rec {
>        };
>      in self;
>  
> +  /* Define a new builder supporting recursive attributes (fixed-point style input)
> +     from an existing one with such support.

"Recursive attributes" does sound like "recursive set", and the latter means the `rec { }` syntax we would like to avoid.

Would there be a (preferably short) name to refer to the `builder (finalAttrs { })` pattern?
