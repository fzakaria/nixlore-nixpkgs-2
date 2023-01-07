From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alttpr-opentracker: 1.8.2 -> 1.8.5
Date: Sat, 07 Jan 2023 10:12:49 +0000
Message-ID: <209427.rc1063985719@nixpkgs.nixlore.dev>
In-Reply-To: <209427.patch.c074d002f154@nixpkgs.nixlore.dev>
References: <209427@nixpkgs.nixlore.dev> <209427.patch.c074d002f154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209427#discussion_r1063985719
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/opentracker/default.nix b/pkgs/tools/games/opentracker/default.nix
> @@ -1,38 +1,43 @@
> [...]
> +  version = "1.8.5";
>  
>    src = fetchFromGitHub {
>      owner = "trippsc2";
>      repo = pname;
> -    rev = version;
> -    sha256 = "0nsmyb1wd86465iri9jxl3jp74gxkscvnmr3687ddbia3dv4fz0z";
> +    rev = "refs/tags/${version}";

This is needed? It doesnt work with just `version`?
