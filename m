From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] update several packages to unicode 15.0.0
Date: Mon, 19 Sep 2022 14:02:12 +0000
Message-ID: <191246.rc974286529@nixpkgs.nixlore.dev>
In-Reply-To: <191246.rc974277917@nixpkgs.nixlore.dev>
References: <191246@nixpkgs.nixlore.dev> <191246.rc974277917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191246#discussion_r974286529
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fntsample/default.nix b/pkgs/tools/misc/fntsample/default.nix
> @@ -17,7 +17,7 @@
>  
>  let
>    ucd-blocks = fetchurl {
> -    url = "https://www.unicode.org/Public/14.0.0/ucd/Blocks.txt";
> +    url = "https://www.unicode.org/Public/15.0.0/ucd/Blocks.txt";
>      hash = "sha256-WYhw3d73s0talykWUoxFav8nZbec1Plkf7WM63Z+fxc=";

Thanks. Fix at: #191925
