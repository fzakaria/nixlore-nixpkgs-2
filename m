From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.lists.{findFirstIndex,commonPrefix}`: init
Date: Sat, 15 Jul 2023 20:06:48 +0000
Message-ID: <243520.rc1264551265@nixpkgs.nixlore.dev>
In-Reply-To: <243520.rc1264515299@nixpkgs.nixlore.dev>
References: <243520@nixpkgs.nixlore.dev> <243520.rc1264515299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243520#discussion_r1264551265
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -637,6 +637,76 @@ rec {
> [...]
> +    commonPrefixLength [ 1 2 3 4 5 6 ] [ 1 2 4 8 ]
> +    => 2
> +    commonPrefixLength [ 1 2 3 ] [ 1 2 3 4 5 ]
> +    => 3
> +    commonPrefixLength [ 1 2 3 ] [ 4 5 6 ]
> +    => 0
> +  */
> +  commonPrefixLength =

Sounds good.
