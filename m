From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Wed, 23 Aug 2023 13:02:56 +0000
Message-ID: <212930.rc1302986336@nixpkgs.nixlore.dev>
In-Reply-To: <212930.rc1239482689@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev> <212930.rc1239482689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#discussion_r1302986336
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -163,3 +163,17 @@ or "hg"), `domain` and `fetchSubmodules`.
>  If `fetchSubmodules` is `true`, `fetchFromSourcehut` uses `fetchgit`
>  or `fetchhg` with `fetchSubmodules` or `fetchSubrepos` set to `true`,
>  respectively. Otherwise, the fetcher uses `fetchzip`.
> +
> +## `fetchFromBittorrent` {#fetchfrombittorrent}
> +
> +`fetchFromBittorrent` expects two arguments. `url` which can either be a Magnet URI (Magnet Link) such as `magnet:?xt=urn:btih:dd8255ecdc7ca55fb0bbf81323d87062db1f6d1c` or a standard HTTP URL pointing to a `.torrent` file such as `https://rtfm.net/warez.torrent`. It can also take a `config` argument which will craft a `settings.json` configuration file and give it to `transmission`, the underlying program that is performing the fetch. The available config options for `transmission` can be found [here](https://github.com/transmission/transmission/blob/main/docs/Editing-Configuration-Files.md#options)

I can point it to `https://github.com/edolstra/nix-warez`, if you want. I don't think there's anything slanderous about it.
