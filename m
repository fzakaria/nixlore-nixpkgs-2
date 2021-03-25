From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haxe: add 4.2.1 and update default version
Date: Thu, 25 Mar 2021 17:47:00 +0000
Message-ID: <116953.rc601713153@nixpkgs.nixlore.dev>
In-Reply-To: <116953.rc597955705@nixpkgs.nixlore.dev>
References: <116953@nixpkgs.nixlore.dev> <116953.rc597955705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116953#discussion_r601713153
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/haxe/default.nix b/pkgs/development/compilers/haxe/default.nix
> @@ -78,7 +105,7 @@ let
>          description = "Programming language targeting JavaScript, Flash, NekoVM, PHP, C++";
>          homepage = "https://haxe.org";
>          license = with licenses; [ gpl2 bsd2 /*?*/ ];  # -> docs/license.txt
> -        maintainers = [ maintainers.marcweber ];
> +        maintainers = [ maintainers.marcweber maintainers.locallycompact ];

This `with` bindings are a matter of taste, really, and change nothing semantically. Also not changing this keeps the diff more readable and saves me the trouble of rebasing again.
