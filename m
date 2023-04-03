From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Mon, 03 Apr 2023 17:54:56 +0000
Message-ID: <217243.rc1156276951@nixpkgs.nixlore.dev>
In-Reply-To: <217243.patch.854693c49316@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev> <217243.patch.854693c49316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#discussion_r1156276951
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
> @@ -273,4 +274,58 @@ in
> [...]
> +                       # disruptive.
> +      "overrideAttrs"
> +
> +      # type = "derivation";
> +      "type"
> +
> +      # optional, but specified in our case
> +      "version"

I don't see why `version` should get propagated here.
