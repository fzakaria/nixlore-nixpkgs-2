From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] RFC42 style knot config
Date: Thu, 03 Jun 2021 18:13:13 +0000
Message-ID: <125543.rc645025299@nixpkgs.nixlore.dev>
In-Reply-To: <125543.patch.b953a93c8d02@nixpkgs.nixlore.dev>
References: <125543@nixpkgs.nixlore.dev> <125543.patch.b953a93c8d02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125543#discussion_r645025299
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -128,4 +128,77 @@ rec {
> [...]
> +
> +    - The parser cares a great deal about the order of keys: for
> +      instance, when defining an ACL, the `id` attribute must be the
> +      first. Unfortunately, this is not documented, nor is the error
> +      message thrown if these conditions aren't fulfilled very
> +      helpful.
> +
> +   … so we have an extra format just for knot.

Yay. :disappointed:
