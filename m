From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] games: /s/name/pname&version/
Date: Tue, 29 Jun 2021 13:13:43 +0000
Message-ID: <127823.rc660603549@nixpkgs.nixlore.dev>
In-Reply-To: <127823.rc657875987@nixpkgs.nixlore.dev>
References: <127823@nixpkgs.nixlore.dev> <127823.rc657875987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127823#discussion_r660603549
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
> @@ -58,7 +58,7 @@ let
>      inherit version;
>  
>      src = fetchurl {
> -      url = "https://dl.xonotic.org/${name}-source.zip";
> +      url = "https://dl.xonotic.org/${pname}-${version}-source.zip";
>        sha256 = "0axxw04fyz6jlfqd0kp7hdrqa0li31sx1pbipf2j5qp9wvqicsay";

i just noticed, that your suggestions are not included. i will make a separate PR
