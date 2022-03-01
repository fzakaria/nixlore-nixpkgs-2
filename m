From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce `types.optionType` and use it for `freeformType`
Date: Tue, 01 Mar 2022 18:31:12 +0000
Message-ID: <149689.rc817036831@nixpkgs.nixlore.dev>
In-Reply-To: <149689.rc816644650@nixpkgs.nixlore.dev>
References: <149689@nixpkgs.nixlore.dev> <149689.rc816644650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149689#discussion_r817036831
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -525,6 +529,31 @@ rec {
>        modules = toList modules;
>      };
>  
> +    # The type of a type!
> +    optionType = mkOptionType {
> +      name = "optionType";
> +      description = "optionType";
> +      check = value: value ? _type && value._type == "option-type";

Applied
