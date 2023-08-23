From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] safecloset: init at 1.3.0
Date: Wed, 23 Aug 2023 19:55:46 +0000
Message-ID: <250860.rc1303478990@nixpkgs.nixlore.dev>
In-Reply-To: <250860.rc1303463184@nixpkgs.nixlore.dev>
References: <250860@nixpkgs.nixlore.dev> <250860.rc1303463184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250860#discussion_r1303478990
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/safecloset/default.nix b/pkgs/applications/misc/safecloset/default.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, stdenv
> +, darwin
> +, xorg

I'm a bit confused, why is xorg special cased?

I found #48219 and #195721 that seems to suggest that this is just for backwards compatibility, or are we planning to move them to top level so maybe this would be better (https://github.com/NixOS/nixpkgs/pull/195721#issuecomment-1287641577)?
