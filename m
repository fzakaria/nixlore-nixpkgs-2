From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve the documentation of `lib.extends` and how it relates to overlays
Date: Wed, 30 Aug 2023 11:43:19 +0000
Message-ID: <248220.rc1310139746@nixpkgs.nixlore.dev>
In-Reply-To: <248220.rc1297140930@nixpkgs.nixlore.dev>
References: <248220@nixpkgs.nixlore.dev> <248220.rc1297140930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248220#discussion_r1310139746
X-GitHub-Login: fricklerhandwerk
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

> Not sure what you mean. Skip introducing names, and assume people read the source?

No, skip the two lines I suggested to leave out. We don't have to define overlays here, just do the same type of sketch you suggested as for the fixed point function.
