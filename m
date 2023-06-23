From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/doc: dedocbookify
Date: Fri, 23 Jun 2023 10:10:12 +0000
Message-ID: <237557.rc1239638042@nixpkgs.nixlore.dev>
In-Reply-To: <237557.patch.b9756b4de176@nixpkgs.nixlore.dev>
References: <237557@nixpkgs.nixlore.dev> <237557.patch.b9756b4de176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237557#discussion_r1239638042
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -134,11 +134,6 @@ let
>              ${if prefix == []
>                then null  # unset => visible
>                else "internal"} = true;
> -            # TODO: hidden during the markdown transition to not expose downstream
> -            # users of the docs infra to markdown if they're not ready for it.
> -            # we don't make this visible conditionally because it can impact
> -            # performance (https://github.com/NixOS/nixpkgs/pull/208407#issuecomment-1368246192)
> -            visible = false;

Home Manager is [still not ready](https://github.com/nix-community/home-manager/issues/4142) to properly render Markdown.
