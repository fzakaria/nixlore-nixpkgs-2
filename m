From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exaile: init at 4.1.1
Date: Mon, 06 Sep 2021 15:28:59 +0000
Message-ID: <120761.rc702976312@nixpkgs.nixlore.dev>
In-Reply-To: <120761.rc621104180@nixpkgs.nixlore.dev>
References: <120761@nixpkgs.nixlore.dev> <120761.rc621104180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120761#discussion_r702976312
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/exaile/default.nix b/pkgs/applications/audio/exaile/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +, lastfmSupport ? false
> +, lyricsManiaSupport ? false
> +, lyricsWikiSupport ? false
> +, multimediaKeySupport ? false
> +, musicBrainzSupport ? false
> +, podcastSupport ? false
> +, streamripperSupport ? false
> +, wikipediaSupport ? false

@ryneeverett Adding too many options is not very productive as we are not build testing all of the combinations. A power user can always do something like `exaile.override { webkitgtk = null; }`.
