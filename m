From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: Add parentheses where description is ambiguous
Date: Fri, 23 Sep 2022 18:59:29 +0000
Message-ID: <191353.rc978983401@nixpkgs.nixlore.dev>
In-Reply-To: <191353.patch.1cbe950384a2@nixpkgs.nixlore.dev>
References: <191353@nixpkgs.nixlore.dev> <191353.patch.1cbe950384a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191353#discussion_r978983401
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -216,19 +250,22 @@ rec {
>      };
>  
>      unspecified = mkOptionType {
> -      name = "unspecified";
> +      name = "unspecified value";
> +      descriptionClass = "noun";

This isn't right, the `name` shouldn't be changed, but instead a `description` should be added
