From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tor-browser: 12.5.6 -> 13.0
Date: Fri, 13 Oct 2023 07:56:19 +0000
Message-ID: <256934.rc1357903301@nixpkgs.nixlore.dev>
In-Reply-To: <256934.rc1357868980@nixpkgs.nixlore.dev>
References: <256934@nixpkgs.nixlore.dev> <256934.rc1357868980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256934#discussion_r1357903301
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser/default.nix b/pkgs/applications/networking/browsers/tor-browser/default.nix
> @@ -99,8 +99,8 @@ lib.warnIf (useHardenedMalloc != null)
>    sources = {
>      x86_64-linux = fetchurl {
>        urls = [
> -        "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz"
>          "https://archive.torproject.org/tor-package-archive/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz"
> +        "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz"

Thanks for confirming with upstream that this is fine.
