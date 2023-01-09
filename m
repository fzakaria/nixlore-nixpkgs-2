From: "t-chab" <t-chab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stylish: fix missing dependencies
Date: Mon, 09 Jan 2023 09:14:24 +0000
Message-ID: <209728.rc1064415216@nixpkgs.nixlore.dev>
In-Reply-To: <209728.rc1064273652@nixpkgs.nixlore.dev>
References: <209728@nixpkgs.nixlore.dev> <209728.rc1064273652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209728#discussion_r1064415216
X-GitHub-Login: t-chab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stylish/default.nix b/pkgs/applications/misc/stylish/default.nix
> @@ -30,10 +50,10 @@ stdenvNoCC.mkDerivation rec {
>        of finding new wallpapers, downloading and switching them via the
>        configs.
>        Styli.sh can search for specific wallpapers from unsplash or download
> -      a random image from the specified subreddits. If you have pywal it also
> -      can set automatically your terminal colors.
> +      a random image from the specified subreddits. If you have pywal
> +      it also can set automatically your terminal colors.

Should be ok now.
