From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] invidious: unstable-2021-11-08 -> unstable-2022-03-16
Date: Tue, 01 Mar 2022 20:34:13 +0000
Message-ID: <150898.rc817120033@nixpkgs.nixlore.dev>
In-Reply-To: <150898.patch.eeacdb911a78@nixpkgs.nixlore.dev>
References: <150898@nixpkgs.nixlore.dev> <150898.patch.eeacdb911a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150898#discussion_r817120033
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/videojs.sh b/pkgs/servers/invidious/videojs.sh
> @@ -0,0 +1,7 @@
> +source $stdenv/setup
> +
> +unpackPhase
> +cd source
> +crystal run scripts/fetch-player-dependencies.cr -- --minified

I think a comment mentioning why this is pure would be nice
