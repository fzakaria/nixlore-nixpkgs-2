From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve the documentation of `lib.extends` and how it relates to overlays
Date: Tue, 29 Aug 2023 15:04:37 +0000
Message-ID: <248220.rc1308976787@nixpkgs.nixlore.dev>
In-Reply-To: <248220.rc1297140930@nixpkgs.nixlore.dev>
References: <248220@nixpkgs.nixlore.dev> <248220.rc1297140930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248220#discussion_r1308976787
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -53,42 +53,96 @@ rec {
>        else converge f x';
>  
>    /*
> -    Modify the contents of an explicitly recursive attribute set in a way that
> -    honors `self`-references. This is accomplished with a function
> +    `extends overlay f` applies the overlay `overlay` to the fixed-point function `f` to get a new fixed-point function.

I think it's very good to mention `extends overlay f` in the beginning, so one can immediately know the order of arguments. I've seen complaints about this being unclear before.
