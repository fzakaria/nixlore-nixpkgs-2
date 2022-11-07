From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mudlet: 4.15.1 -> 4.16.0
Date: Mon, 07 Nov 2022 17:20:25 +0000
Message-ID: <199944.rc1015699482@nixpkgs.nixlore.dev>
In-Reply-To: <199944.patch.ae5ed8ce226d@nixpkgs.nixlore.dev>
References: <199944@nixpkgs.nixlore.dev> <199944.patch.ae5ed8ce226d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199944#discussion_r1015699482
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
> @@ -98,7 +123,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Crossplatform mud client";
>      homepage = "https://www.mudlet.org/";
> -    maintainers = [ maintainers.wyvie maintainers.pstn ];
> +    maintainers = [ maintainers.wyvie maintainers.pstn maintainers.cpu ];

```suggestion
    maintainers = [ maintainers.wyvie maintainers.pstn maintainers.cpu ];
    maintainers = with maintainers; [ wyvie pstn cpu ];
```
