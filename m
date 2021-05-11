From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sage: 9.3rc4 -> 9.3
Date: Tue, 11 May 2021 19:23:44 +0000
Message-ID: <122592.rc630459991@nixpkgs.nixlore.dev>
In-Reply-To: <122592.patch.b413d3570a93@nixpkgs.nixlore.dev>
References: <122592@nixpkgs.nixlore.dev> <122592.patch.b413d3570a93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122592#discussion_r630459991
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sage-src.nix b/pkgs/applications/science/math/sage/sage-src.nix
> @@ -78,6 +78,20 @@ stdenv.mkDerivation rec {
>  
>      # ignore a deprecation warning for usage of `cmp` in the attrs library in the doctests
>      ./patches/ignore-cmp-deprecation.patch
> +
> +    # https://trac.sagemath.org/ticket/30801. this patch has not been

It looks like the update caused quite a few problems along the way. I think it would be better to wait until the ticket has been reviewed upstream.
