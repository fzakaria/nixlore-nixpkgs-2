From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haxor-news: use python3, fix build
Date: Mon, 02 Nov 2020 08:13:43 +0000
Message-ID: <102391.rc515799362@nixpkgs.nixlore.dev>
In-Reply-To: <102391.patch.09608d2a0c22@nixpkgs.nixlore.dev>
References: <102391@nixpkgs.nixlore.dev> <102391.patch.09608d2a0c22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102391#discussion_r515799362
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/haxor-news/default.nix b/pkgs/applications/misc/haxor-news/default.nix
> @@ -1,20 +1,35 @@
> [...]
> -    sha256 = "5b9af8338a0f8b95a8133b66ef106553823813ac171c0aefa3f3f2dbeb4d7f88";
> -  };
> -
> -  # allow newer click version
> -  patches = fetchpatch {
> -    url = "${meta.homepage}/commit/5b0d3ef1775756ca15b6d83fba1fb751846b5427.patch";
> -    sha256 = "1551knh2f7yarqzcpip16ijmbx8kzdna8cihxlxx49ww55f5sg67";
> +  version = "unstable-2020-10-20";

I'm not sure here... I mean, does it hurt to keep the old release and have an `haxor-news-unstable` attribute?

I also think that this piece of software is nothing critical, so we _could_ do it this way, but I'd prefer another maintainer if we do it. You're welcome to add yourself (in a dedicated commit I guess) to the maintainers!
