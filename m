From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mudlet: 4.15.1 -> 4.16.0
Date: Mon, 07 Nov 2022 17:38:27 +0000
Message-ID: <199944.rc1015717061@nixpkgs.nixlore.dev>
In-Reply-To: <199944.rc1015699482@nixpkgs.nixlore.dev>
References: <199944@nixpkgs.nixlore.dev> <199944.rc1015699482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199944#discussion_r1015717061
X-GitHub-Login: cpu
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

Fixed as of ae5ed8ce226db3913adf7b1107487f53bd8c69da.
