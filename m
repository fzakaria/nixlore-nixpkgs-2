From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Fri, 07 Aug 2026 19:48:57 +0000
Message-ID: <225601.rc3738376775@nixpkgs.nixlore.dev>
In-Reply-To: <225601.rc3715239415@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.rc3715239415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r3738376775
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -6,784 +6,550 @@
>  }:
>  
>  let
> -  inherit (lib)

Thank you for taking it on <3

Let's add a release note last, I'd rather avoid dealing with merge conflicts if I can.
