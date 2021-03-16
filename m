From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: 3.4.6 -> 4.2.1
Date: Tue, 16 Mar 2021 16:16:48 +0000
Message-ID: <116302.rc595325683@nixpkgs.nixlore.dev>
In-Reply-To: <116302.rc594765161@nixpkgs.nixlore.dev>
References: <116302@nixpkgs.nixlore.dev> <116302.rc594765161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116302#discussion_r595325683
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/neko/default.nix b/pkgs/development/compilers/neko/default.nix
> @@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
>      description = "A high-level dynamically typed programming language";
>      homepage = "https://nekovm.org";
>      license = licenses.lgpl21;
> -    maintainers = [ maintainers.marcweber ];
> +    maintainers = [ maintainers.locallycompact ];

Leave them in for now, maintainer activity is not policed in nixpkgs afaik, they can always remove themselves. It's a list after all and two maintainers are always better than one :)
