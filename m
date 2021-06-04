From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earthly: add missing buildFlags and tags
Date: Fri, 04 Jun 2021 15:25:08 +0000
Message-ID: <125530.rc645660072@nixpkgs.nixlore.dev>
In-Reply-To: <125530.rc645655862@nixpkgs.nixlore.dev>
References: <125530@nixpkgs.nixlore.dev> <125530.rc645655862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125530#discussion_r645660072
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/earthly/default.nix b/pkgs/development/tools/earthly/default.nix
> @@ -13,6 +13,18 @@ buildGoModule rec {
>  
>    vendorSha256 = "sha256-q3dDV0eop2NxXHFrlppWsZrO2Hz1q5xhs1DnB6PvG9g=";
>  
> +  buildFlagsArray = ''
> +    -ldflags=

ah shrinking
https://lukeeckley.com/post/useful-go-build-flags/

`We can omit the symbol table, debug information and the DWARF table with the following flags: -s -w`
