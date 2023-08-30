From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve the documentation of `lib.extends` and how it relates to overlays
Date: Wed, 30 Aug 2023 11:09:53 +0000
Message-ID: <248220.rc1310101613@nixpkgs.nixlore.dev>
In-Reply-To: <248220.rc1297140930@nixpkgs.nixlore.dev>
References: <248220@nixpkgs.nixlore.dev> <248220.rc1297140930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248220#discussion_r1310101613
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

I don't think that the descriptive language says much about what's happening - at least not to me - while the later examples explain a lot. It's fine if we say "extend a function with an overlay" if the fixed point aspect doesn't matter, and it's fine to show a brief example for argument order, but then it should also contain a sample overlay.

But still I think it would be enough just to skip that and go right to the next part.
